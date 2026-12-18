import {
  FunctionsHttpError,
  isAuthRetryableFetchError,
  isAuthSessionMissingError,
  type AuthError,
  type PostgrestError,
  type Session,
  type User,
} from '@supabase/supabase-js';
import * as Linking from 'expo-linking';
import {
  createContext,
  type PropsWithChildren,
  useCallback,
  useContext,
  useEffect,
  useEffectEvent,
  useMemo,
  useRef,
  useState,
} from 'react';
import { AppState, Platform } from 'react-native';

import type { MemberType, UserProfile } from '@/domain/database';
import type { RegistrationFamilyMemberInput } from '@/domain/registration';
import {
  parsePasswordRecoveryLink,
  passwordRecoveryRedirectUrl,
} from '@/features/auth/password-recovery-link';
import { readPersistedSession, supabase, verifySessionUser } from '@/features/auth/supabase';
import { useCoalescedRead } from '@/features/network/coalesced-read';
import {
  getSupabaseReadFailureKind,
  withSupabaseReadTimeout,
} from '@/features/network/supabase-read';

type AuthResult = {
  error: AuthError | null;
};

type SignUpResult = AuthResult & {
  requiresEmailConfirmation: boolean;
};

type ProfileUpdateResult = {
  error: PostgrestError | null;
};

export type DeleteAccountErrorCode =
  | 'deletion_failed'
  | 'last_admin'
  | 'unauthorized';

type DeleteAccountResult = {
  code: DeleteAccountErrorCode | null;
  error: Error | null;
};

type PasswordRecoveryStatus = 'error' | 'idle' | 'processing' | 'ready' | 'retryable';

type AuthContextValue = {
  changeEmail: (currentPassword: string, newEmail: string) => Promise<AuthResult>;
  changePassword: (currentPassword: string, newPassword: string) => Promise<AuthResult>;
  completePasswordRecovery: (newPassword: string) => Promise<AuthResult>;
  deleteAccount: () => Promise<DeleteAccountResult>;
  handlePasswordRecoveryUrl: (url: string) => Promise<boolean>;
  hasCheckedPasswordRecoveryLink: boolean;
  isAdmin: boolean;
  isLoading: boolean;
  isRefreshing: boolean;
  hasProfileError: boolean;
  profile: UserProfile | null;
  profileRefreshError: Error | null;
  passwordRecoveryStatus: PasswordRecoveryStatus;
  refreshProfile: (afterChange?: boolean) => Promise<void>;
  requestPasswordReset: (email: string) => Promise<AuthResult>;
  retryPasswordRecovery: () => Promise<boolean>;
  session: Session | null;
  signIn: (email: string, password: string) => Promise<AuthResult>;
  signOut: () => Promise<AuthResult>;
  signUp: (
    firstName: string,
    surname: string,
    age: number,
    email: string,
    password: string,
    memberType: MemberType,
    partySize: number,
    luggageCount: number,
    simCardCount: number,
    familyMembers?: RegistrationFamilyMemberInput[],
    birthDate?: string,
    carryOnCount?: number,
  ) => Promise<SignUpResult>;
  updateCarryOnCount: (carryOnCount: number) => Promise<ProfileUpdateResult>;
  updateLuggageCount: (luggageCount: number) => Promise<ProfileUpdateResult>;
  updatePartySize: (partySize: number) => Promise<ProfileUpdateResult>;
  updateSimCardCount: (simCardCount: number) => Promise<ProfileUpdateResult>;
  user: User | null;
};

type ProfileSyncState = {
  error: Error | null;
  profile: UserProfile | null;
  status: 'error' | 'idle' | 'loading' | 'ready' | 'refreshing';
  userId: string | null;
};

type PasswordRecoveryState = {
  hasCheckedLink: boolean;
  status: PasswordRecoveryStatus;
};

type PasswordRecoveryAttempt = {
  key: string;
  result: Promise<boolean>;
  retryUrl: string | null;
};

const profileColumns =
  'id, user_id, display_name, member_type, party_size, luggage_count, sim_card_count, family_id, role, is_sick, is_battery_empty, created_at, updated_at, carry_on_count';

const initialProfileSyncState: ProfileSyncState = {
  error: null,
  profile: null,
  status: 'idle',
  userId: null,
};

const initialPasswordRecoveryState: PasswordRecoveryState = {
  hasCheckedLink: false,
  status: 'idle',
};

function isRejectedSession(error: AuthError) {
  return (
    isAuthSessionMissingError(error) ||
    error.status === 401 || error.status === 403 || error.status === 404 ||
    ['bad_jwt', 'user_not_found', 'session_not_found', 'user_banned',
      'refresh_token_not_found', 'refresh_token_already_used'].includes(error.code ?? '')
  );
}

function getProfileRefreshError(error: unknown) {
  if (error instanceof Error) {
    return error;
  }

  if (
    typeof error === 'object' &&
    error !== null &&
    'message' in error &&
    typeof error.message === 'string'
  ) {
    return new Error(error.message);
  }

  return new Error('Das Profil konnte nicht geladen werden.');
}

async function getDeleteAccountErrorCode(error: unknown) {
  if (error instanceof FunctionsHttpError) {
    try {
      const body = (await error.context.json()) as { code?: unknown };

      if (body.code === 'last_admin' || body.code === 'unauthorized') {
        return body.code;
      }
    } catch {
      // Fall through to the non-specific error shown by the account screen.
    }
  }

  return 'deletion_failed' as const;
}

const AuthContext = createContext<AuthContextValue | null>(null);

export function AuthProvider({ children }: PropsWithChildren) {
  const [isSessionLoading, setIsSessionLoading] = useState(true);
  const [passwordRecoveryState, setPasswordRecoveryState] = useState(
    initialPasswordRecoveryState,
  );
  const [profileSyncState, setProfileSyncState] = useState(initialProfileSyncState);
  const [session, setSession] = useState<Session | null>(null);
  const profileSyncStateRef = useRef(initialProfileSyncState);
  const profileRequestSequence = useRef(0);
  const sessionUserIdRef = useRef<string | null>(null);
  const sessionRef = useRef<Session | null>(null);
  const pendingSessionCleanup = useRef<Promise<void> | null>(null);
  const passwordRecoveryAttempt = useRef<PasswordRecoveryAttempt | null>(null);

  const updateProfileSyncState = useCallback(
    (update: (current: ProfileSyncState) => ProfileSyncState) => {
      const nextState = update(profileSyncStateRef.current);
      profileSyncStateRef.current = nextState;
      setProfileSyncState(nextState);
    },
    [],
  );

  const applySession = useCallback(
    (nextSession: Session | null) => {
      const nextUserId = nextSession?.user.id ?? null;
      const hasNewAccessToken = sessionRef.current?.access_token !== nextSession?.access_token;
      sessionRef.current = nextSession;

      if (sessionUserIdRef.current !== nextUserId) {
        sessionUserIdRef.current = nextUserId;
        profileRequestSequence.current += 1;
        updateProfileSyncState(() => ({
          error: null,
          profile: null,
          status: nextUserId ? 'loading' : 'idle',
          userId: nextUserId,
        }));
      } else if (hasNewAccessToken) {
        // A delayed rejection of the previous token cannot revoke its renewal.
        profileRequestSequence.current += 1;
      }

      setSession(nextSession);
    },
    [updateProfileSyncState],
  );

  const discardRejectedSession = useCallback(async () => {
    // A new login must wait until the SDK finishes removing the old credentials.
    setIsSessionLoading(true);
    applySession(null);
    const cleanup = supabase.auth.signOut({ scope: 'local' }).then(() => undefined);
    pendingSessionCleanup.current = cleanup;

    try {
      await cleanup;
    } finally {
      if (pendingSessionCleanup.current === cleanup) {
        pendingSessionCleanup.current = null;
        setIsSessionLoading(false);
      }
    }
  }, [applySession]);

  const handlePasswordRecoveryUrl = useCallback(
    async (url: string, retry = false) => {
      const recoveryLink = parsePasswordRecoveryLink(url);

      if (!recoveryLink) {
        return false;
      }

      const key = JSON.stringify(recoveryLink);
      const previousAttempt = passwordRecoveryAttempt.current;
      // Linking can deliver the same callback via both the launch URL and a URL event.
      if (previousAttempt?.key === key && (!retry || !previousAttempt.retryUrl)) {
        return previousAttempt.result;
      }

      const attempt: PasswordRecoveryAttempt = {
        key,
        retryUrl: null,
        result: Promise.resolve().then(async () => {
          await previousAttempt?.result;
          await pendingSessionCleanup.current?.catch(() => undefined);
          if (passwordRecoveryAttempt.current !== attempt) return true;

          let status: PasswordRecoveryStatus = 'error';
          if (recoveryLink.kind !== 'error') {
            try {
              const { data, error } =
                recoveryLink.kind === 'implicit'
                  ? await supabase.auth.setSession({
                      access_token: recoveryLink.accessToken,
                      refresh_token: recoveryLink.refreshToken,
                    })
                  : recoveryLink.kind === 'pkce'
                    ? await supabase.auth.exchangeCodeForSession(
                        recoveryLink.code,
                        recoveryLink.flowId ? { flowId: recoveryLink.flowId } : undefined,
                      )
                    : await supabase.auth.verifyOtp({
                        token_hash: recoveryLink.tokenHash,
                        type: 'recovery',
                      });

              if (passwordRecoveryAttempt.current !== attempt) return true;

              if (!error && data.session) {
                applySession(data.session);
                status = 'ready';
              } else if (error && (
                isAuthRetryableFetchError(error) ||
                error.status === 429 ||
                (error.status ?? 0) >= 500 ||
                (!error.status && getSupabaseReadFailureKind(error) !== 'server')
              )) {
                status = 'retryable';
              }
            } catch {
              status = 'retryable';
            }
          }

          if (passwordRecoveryAttempt.current === attempt) {
            attempt.retryUrl = status === 'retryable' ? url : null;
            setPasswordRecoveryState({ hasCheckedLink: true, status });
          }
          return true;
        }),
      };

      passwordRecoveryAttempt.current = attempt;
      setPasswordRecoveryState({ hasCheckedLink: true, status: 'processing' });
      return attempt.result;
    },
    [applySession],
  );

  const retryPasswordRecovery = useCallback(async () => {
    const url = passwordRecoveryAttempt.current?.retryUrl;
    return url ? handlePasswordRecoveryUrl(url, true) : false;
  }, [handlePasswordRecoveryUrl]);

  useEffect(() => {
    let isMounted = true;
    let hasReceivedAuthEvent = false;

    const {
      data: { subscription },
    } = supabase.auth.onAuthStateChange((event, nextSession) => {
      // INITIAL_SESSION also carries null when a refresh failed temporarily.
      // Let getSession below distinguish that from a genuinely missing session.
      if (event === 'INITIAL_SESSION' && !nextSession) {
        return;
      }

      if (isMounted) {
        hasReceivedAuthEvent = true;
        applySession(nextSession);

        if (event === 'SIGNED_OUT') {
          setPasswordRecoveryState((current) =>
            current.status === 'ready' ? { hasCheckedLink: true, status: 'idle' } : current,
          );
        }

        setIsSessionLoading(Boolean(pendingSessionCleanup.current));
      }
    });

    supabase.auth
      .getSession()
      .then(async ({ data, error }) => {
        if (!isMounted || hasReceivedAuthEvent) {
          return;
        }

        // A transient refresh failure leaves the SDK's stored credentials intact.
        // Keep that identity while auto-refresh retries; never write old tokens
        // back or restore sessions rejected/revoked by the server. Profile reads
        // and all permissions still require successful server authorization.
        const nextSession = isAuthRetryableFetchError(error)
          ? await readPersistedSession()
          : error
            ? null
            : data.session;

        if (isMounted && !hasReceivedAuthEvent) {
          applySession(nextSession);
        }
      })
      .catch(() => {
        // Storage/initialization can also reject. Do not leave an unhandled
        // promise or overwrite a newer login/logout event in that case.
      })
      .finally(() => {
        if (isMounted) {
          setIsSessionLoading(Boolean(pendingSessionCleanup.current));
        }
      });

    const appStateSubscription =
      Platform.OS === 'web'
        ? null
        : AppState.addEventListener('change', (state) => {
            if (state === 'active') {
              supabase.auth.startAutoRefresh();
            } else {
              supabase.auth.stopAutoRefresh();
            }
          });

    if (Platform.OS !== 'web' && AppState.currentState === 'active') {
      supabase.auth.startAutoRefresh();
    }

    return () => {
      isMounted = false;
      subscription.unsubscribe();
      appStateSubscription?.remove();

      if (Platform.OS !== 'web') {
        supabase.auth.stopAutoRefresh();
      }
    };
  }, [applySession]);

  useEffect(() => {
    let isMounted = true;
    const subscription = Linking.addEventListener('url', ({ url }) => {
      void handlePasswordRecoveryUrl(url);
    });

    Linking.getInitialURL()
      .then(async (url) => {
        if (!isMounted) {
          return;
        }

        // A recovery link already received from the listener is newer than the launch URL.
        const handled = url && !passwordRecoveryAttempt.current
          ? await handlePasswordRecoveryUrl(url)
          : false;

        if (isMounted && !handled) {
          setPasswordRecoveryState((current) => ({
            ...current,
            hasCheckedLink: true,
          }));
        }
      })
      .catch(() => {
        if (isMounted) {
          setPasswordRecoveryState((current) =>
            current.hasCheckedLink ? current : { hasCheckedLink: true, status: 'error' },
          );
        }
      });

    return () => {
      isMounted = false;
      subscription.remove();
    };
  }, [handlePasswordRecoveryUrl]);

  const loadProfile = useCallback(async () => {
    const currentSession = sessionRef.current;
    const userId = currentSession?.user.id;
    const requestSequence = ++profileRequestSequence.current;

    if (!userId) {
      return;
    }

    const hasCurrentProfile =
      profileSyncStateRef.current.userId === userId &&
      profileSyncStateRef.current.profile?.user_id === userId;

    updateProfileSyncState((current) => {
      if (current.userId !== userId) {
        return current;
      }

      return {
        ...current,
        error: null,
        profile: hasCurrentProfile ? current.profile : null,
        status: hasCurrentProfile ? 'refreshing' : 'loading',
      };
    });

    try {
      if (currentSession.expires_at && currentSession.expires_at <= Date.now() / 1000 + 30) {
        // The main SDK owns token renewal. Do not mistake an expired token for
        // deletion or feed an old token into its shared authentication state.
        throw new Error('Die Anmeldung wird erneuert. Bitte versuche es erneut.');
      }

      // getSession can restore a still-unexpired JWT for a deleted account.
      // Verify the account with Auth before trusting any stored profile/role.
      const { data: authData, error: authError } = await withSupabaseReadTimeout((signal) =>
        verifySessionUser(currentSession.access_token, signal),
      );

      if (requestSequence !== profileRequestSequence.current || sessionUserIdRef.current !== userId) {
        return;
      }

      if ((authError && isRejectedSession(authError)) || (!authError && authData.user?.id !== userId)) {
        await discardRejectedSession();
        return;
      }

      if (authError) throw authError;

      const { data, error } = await withSupabaseReadTimeout((signal) =>
        supabase
          .from('profiles')
          .select(profileColumns)
          .eq('user_id', userId)
          .abortSignal(signal)
          .maybeSingle(),
      );

      if (error) {
        throw error;
      }

      if (
        requestSequence === profileRequestSequence.current &&
        sessionUserIdRef.current === userId
      ) {
        if (!data) {
          // A successful empty read means this account no longer has a profile.
          await discardRejectedSession();
          return;
        }

        updateProfileSyncState((current) => {
          if (current.userId !== userId) {
            return current;
          }

          return { error: null, profile: data, status: 'ready', userId };
        });
      }
    } catch (error) {
      if (
        requestSequence === profileRequestSequence.current &&
        sessionUserIdRef.current === userId
      ) {
        const profileRefreshError = getProfileRefreshError(error);

        updateProfileSyncState((current) => {
          if (current.userId !== userId) {
            return current;
          }

          const canKeepProfile = current.profile?.user_id === userId;

          return {
            ...current,
            error: profileRefreshError,
            profile: canKeepProfile ? current.profile : null,
            status: canKeepProfile ? 'ready' : 'error',
          };
        });
      }
    }
  }, [discardRejectedSession, updateProfileSyncState]);

  const token = session?.access_token;
  const profileReads = useCoalescedRead(useCallback(async () => {
    if (sessionRef.current?.access_token === token) await loadProfile();
  }, [loadProfile, token]));
  const refreshProfile = useCallback((afterChange = false) => {
    if (sessionRef.current?.access_token !== token) return Promise.resolve();
    if (afterChange) profileRequestSequence.current += 1;
    return profileReads.refresh(afterChange);
  }, [profileReads, token]);

  useEffect(() => {
    if (!session?.user.id || isSessionLoading) {
      return;
    }

    const profileLoadTimeout = setTimeout(() => void refreshProfile(), 0);

    return () => {
      clearTimeout(profileLoadTimeout);
      profileReads.reset();
      profileRequestSequence.current += 1;
    };
  }, [isSessionLoading, profileReads, refreshProfile, session?.user.id]);

  const refreshFromSubscription = useEffectEvent((userId: string, afterChange = false) => {
    if (sessionUserIdRef.current === userId) void refreshProfile(afterChange);
  });

  useEffect(() => {
    const userId = session?.user.id;

    if (!userId) {
      return;
    }

    let needsRejoin = false;
    const channel = supabase
      .channel(`own-profile:${userId}`)
      .on(
        'postgres_changes',
        {
          event: 'UPDATE',
          filter: `user_id=eq.${userId}`,
          schema: 'public',
          table: 'profiles',
        },
        () => refreshFromSubscription(userId, true),
      )
      .on(
        'postgres_changes',
        { event: 'DELETE', schema: 'public', table: 'profiles' },
        (payload) => {
          // DELETE events cannot use a Realtime filter; only the primary key
          // is available under RLS with the default replica identity.
          if (payload.old.id === profileSyncStateRef.current.profile?.id) {
            refreshFromSubscription(userId, true);
          }
        },
      )
      .subscribe((status) => {
        if (status === 'SUBSCRIBED' && needsRejoin) refreshFromSubscription(userId, true);
        needsRejoin = true;
      });
    const appStateSubscription = AppState.addEventListener('change', (state) => {
      if (state === 'active') {
        refreshFromSubscription(userId);
      }
    });
    const refreshWhenVisible = () => {
      if (Platform.OS === 'web'
        ? typeof document === 'undefined' || document.visibilityState === 'visible'
        : AppState.currentState === 'active') {
        refreshFromSubscription(userId);
      }
    };
    const refreshInterval = setInterval(refreshWhenVisible, 30_000);

    if (Platform.OS === 'web' && typeof window !== 'undefined') {
      window.addEventListener('focus', refreshWhenVisible);
      window.addEventListener('online', refreshWhenVisible);
      document.addEventListener('visibilitychange', refreshWhenVisible);
    }

    return () => {
      clearInterval(refreshInterval);
      appStateSubscription.remove();
      if (Platform.OS === 'web' && typeof window !== 'undefined') {
        window.removeEventListener('focus', refreshWhenVisible);
        window.removeEventListener('online', refreshWhenVisible);
        document.removeEventListener('visibilitychange', refreshWhenVisible);
      }
      void supabase.removeChannel(channel);
    };
  }, [session?.user.id]);

  const signIn = useCallback(async (email: string, password: string) => {
    await pendingSessionCleanup.current?.catch(() => undefined);
    const { error } = await supabase.auth.signInWithPassword({ email, password });
    return { error };
  }, []);

  const signUp = useCallback(
    async (
      firstName: string,
      surname: string,
      age: number,
      email: string,
      password: string,
      memberType: MemberType,
      partySize: number,
      luggageCount: number,
      simCardCount: number,
      familyMembers?: RegistrationFamilyMemberInput[],
      birthDate?: string,
      carryOnCount?: number,
    ) => {
      await pendingSessionCleanup.current?.catch(() => undefined);
      const { data, error } = await supabase.auth.signUp({
        email,
        password,
        options: {
          data: {
            age,
            display_name: `${firstName.trim()} ${surname.trim()}`.slice(0, 80),
            name: firstName.trim(),
            surname: surname.trim(),
            luggage_count: luggageCount,
            member_type: memberType,
            party_size: partySize,
            sim_card_count: simCardCount,
            ...(familyMembers ? { family_members: familyMembers } : {}),
            ...(birthDate ? { birth_date: birthDate } : {}),
            ...(carryOnCount !== undefined ? { carry_on_count: carryOnCount } : {}),
          },
        },
      });

      return {
        error,
        requiresEmailConfirmation: !error && !data.session,
      };
    },
    [],
  );

  const signOut = useCallback(async () => {
    const { error } = await supabase.auth.signOut({ scope: 'local' });

    if (!error) {
      applySession(null);
    }

    return { error };
  }, [applySession]);

  const verifyCurrentPassword = useCallback(
    async (currentPassword: string) => {
      if (!session?.user.email) {
        return { error: null, verified: false };
      }

      const { error } = await supabase.auth.signInWithPassword({
        email: session.user.email,
        password: currentPassword,
      });

      return { error, verified: !error };
    },
    [session],
  );

  const changeEmail = useCallback(
    async (currentPassword: string, newEmail: string) => {
      const verification = await verifyCurrentPassword(currentPassword);

      if (!verification.verified) {
        if (!verification.error) {
          throw new Error('Das Konto hat keine E-Mail-Adresse.');
        }

        return { error: verification.error };
      }

      const { error } = await supabase.auth.updateUser({ email: newEmail });
      return { error };
    },
    [verifyCurrentPassword],
  );

  const changePassword = useCallback(
    async (currentPassword: string, newPassword: string) => {
      const verification = await verifyCurrentPassword(currentPassword);

      if (!verification.verified) {
        if (!verification.error) {
          throw new Error('Das Konto hat keine E-Mail-Adresse.');
        }

        return { error: verification.error };
      }

      const { error } = await supabase.auth.updateUser({ password: newPassword });
      return { error };
    },
    [verifyCurrentPassword],
  );

  const requestPasswordReset = useCallback(async (email: string) => {
    const { error } = await supabase.auth.resetPasswordForEmail(email, {
      redirectTo: passwordRecoveryRedirectUrl(),
    });
    return { error };
  }, []);

  const completePasswordRecovery = useCallback(
    async (newPassword: string) => {
      if (passwordRecoveryState.status !== 'ready' || !session) {
        throw new Error('Es ist keine gültige Recovery-Session aktiv.');
      }

      const { error } = await supabase.auth.updateUser({ password: newPassword });

      if (error) {
        return { error };
      }

      // Global logout revokes remaining refresh tokens after a password reset.
      // The installed SDK removes the current local session even when Auth
      // reports that the already-invalidated server session no longer exists.
      await supabase.auth.signOut({ scope: 'global' });
      applySession(null);
      setPasswordRecoveryState({
        ...initialPasswordRecoveryState,
        hasCheckedLink: true,
      });
      return { error: null };
    },
    [applySession, passwordRecoveryState.status, session],
  );

  const deleteAccount = useCallback(async (): Promise<DeleteAccountResult> => {
    if (!session) {
      return {
        code: 'unauthorized',
        error: new Error('Für die Kontolöschung ist eine Anmeldung erforderlich.'),
      };
    }

    const { data, error } = await supabase.functions.invoke<{
      code?: string;
      message?: string;
    }>('delete-account', {
      body: {},
      method: 'POST',
    });

    if (error) {
      return {
        code: await getDeleteAccountErrorCode(error),
        error,
      };
    }

    if (data?.code !== 'account_deleted') {
      return {
        code: 'deletion_failed',
        error: new Error('Die Löschfunktion hat den Erfolg nicht bestätigt.'),
      };
    }

    await supabase.auth.signOut({ scope: 'local' });
    applySession(null);
    setPasswordRecoveryState({
      ...initialPasswordRecoveryState,
      hasCheckedLink: true,
    });
    return { code: null, error: null };
  }, [applySession, session]);

  const updateProfileCounts = useCallback(
    async (counts: Partial<Pick<UserProfile,
      'party_size' | 'luggage_count' | 'carry_on_count' | 'sim_card_count'
    >>) => {
      const userId = session?.user.id;

      if (!userId) {
        throw new Error('Für die Änderung ist eine Anmeldung erforderlich.');
      }

      const { data, error } = await supabase
        .from('profiles')
        .update(counts)
        .eq('user_id', userId)
        .select(profileColumns)
        .single();

      if (!error && sessionUserIdRef.current === userId) {
        profileRequestSequence.current += 1;
        updateProfileSyncState((current) =>
          current.userId === userId
            ? { error: null, profile: data, status: 'ready', userId }
            : current,
        );
      }

      return { error };
    },
    [session, updateProfileSyncState],
  );

  const updatePartySize = useCallback(
    (partySize: number) => updateProfileCounts({ party_size: partySize }),
    [updateProfileCounts],
  );

  const updateLuggageCount = useCallback(
    (luggageCount: number) => updateProfileCounts({ luggage_count: luggageCount }),
    [updateProfileCounts],
  );

  const updateCarryOnCount = useCallback(
    (carryOnCount: number) => updateProfileCounts({ carry_on_count: carryOnCount }),
    [updateProfileCounts],
  );

  const updateSimCardCount = useCallback(
    (simCardCount: number) => updateProfileCounts({ sim_card_count: simCardCount }),
    [updateProfileCounts],
  );

  const currentProfile =
    profileSyncState.userId === session?.user.id &&
    profileSyncState.profile?.user_id === session?.user.id
      ? profileSyncState.profile
      : null;
  const isLoading =
    isSessionLoading ||
    Boolean(
      session &&
        (profileSyncState.userId !== session.user.id || profileSyncState.status === 'loading'),
    );
  const isRefreshing = Boolean(currentProfile && profileSyncState.status === 'refreshing');
  const hasProfileError = Boolean(session && !isLoading && currentProfile === null);
  const profileRefreshError =
    session && profileSyncState.userId === session.user.id
      ? profileSyncState.error
      : null;

  const value = useMemo<AuthContextValue>(
    () => ({
      changeEmail,
      changePassword,
      completePasswordRecovery,
      deleteAccount,
      handlePasswordRecoveryUrl,
      hasProfileError,
      hasCheckedPasswordRecoveryLink: passwordRecoveryState.hasCheckedLink,
      isAdmin: currentProfile?.role === 'admin',
      isLoading,
      isRefreshing,
      profile: currentProfile,
      profileRefreshError,
      passwordRecoveryStatus: passwordRecoveryState.status,
      refreshProfile,
      requestPasswordReset,
      retryPasswordRecovery,
      session,
      signIn,
      signOut,
      signUp,
      updateCarryOnCount,
      updateLuggageCount,
      updateSimCardCount,
      user: session?.user ?? null,
      updatePartySize,
    }),
    [
      changeEmail,
      changePassword,
      completePasswordRecovery,
      currentProfile,
      deleteAccount,
      handlePasswordRecoveryUrl,
      hasProfileError,
      isLoading,
      isRefreshing,
      profileRefreshError,
      passwordRecoveryState,
      refreshProfile,
      requestPasswordReset,
      retryPasswordRecovery,
      session,
      signIn,
      signOut,
      signUp,
      updateCarryOnCount,
      updateLuggageCount,
      updateSimCardCount,
      updatePartySize,
    ],
  );

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
}

export function useAuth() {
  const value = useContext(AuthContext);

  if (!value) {
    throw new Error('useAuth muss innerhalb von AuthProvider verwendet werden.');
  }

  return value;
}
