import {
  afterAll,
  afterEach,
  beforeAll,
  beforeEach,
  describe,
  expect,
  it,
  jest,
} from '@jest/globals';
import * as Linking from 'expo-linking';
import {
  AuthApiError,
  AuthRetryableFetchError,
  FunctionsHttpError,
  PostgrestError,
  type AuthChangeEvent,
  type Session,
  type User,
  type UserResponse,
} from '@supabase/supabase-js';
import { useEffect } from 'react';
import { AppState, Platform, type AppStateStatus, type NativeEventSubscription } from 'react-native';
import { act, create, type ReactTestRenderer } from 'react-test-renderer';
import type { Mock } from 'jest-mock';

import type { UserProfile } from '@/domain/database';
import { AuthProvider, useAuth } from '@/features/auth/auth-context';
import { readPersistedSession, supabase, verifySessionUser } from '@/features/auth/supabase';

jest.mock('expo-linking', () => ({
  addEventListener: jest.fn(),
  createURL: jest.fn(),
  getInitialURL: jest.fn(),
}));

jest.mock('@/features/auth/supabase', () => ({
  readPersistedSession: jest.fn(),
  verifySessionUser: jest.fn(),
  supabase: {
    auth: {
      exchangeCodeForSession: jest.fn(),
      getSession: jest.fn(),
      onAuthStateChange: jest.fn(),
      resetPasswordForEmail: jest.fn(),
      setSession: jest.fn(),
      signInWithPassword: jest.fn(),
      signOut: jest.fn(),
      signUp: jest.fn(),
      startAutoRefresh: jest.fn(),
      stopAutoRefresh: jest.fn(),
      updateUser: jest.fn(),
      verifyOtp: jest.fn(),
    },
    channel: jest.fn(),
    from: jest.fn(),
    functions: {
      invoke: jest.fn(),
    },
    removeChannel: jest.fn(),
  },
}));

type AuthValue = ReturnType<typeof useAuth>;
type AuthStateChangeCallback = (event: AuthChangeEvent, session: Session | null) => void;
type ProfileQueryResponse = {
  data: UserProfile | null;
  error: PostgrestError | null;
};
type MockFunction = Mock<(...args: never[]) => unknown>;
type MockChannel = {
  on: MockFunction;
  subscribe: MockFunction;
};
type MockSupabase = {
  auth: {
    exchangeCodeForSession: MockFunction;
    getSession: MockFunction;
    onAuthStateChange: MockFunction;
    resetPasswordForEmail: MockFunction;
    setSession: MockFunction;
    signInWithPassword: MockFunction;
    signOut: MockFunction;
    signUp: MockFunction;
    startAutoRefresh: MockFunction;
    stopAutoRefresh: MockFunction;
    updateUser: MockFunction;
    verifyOtp: MockFunction;
  };
  channel: MockFunction;
  from: MockFunction;
  functions: {
    invoke: MockFunction;
  };
  removeChannel: MockFunction;
};

type Deferred<T> = {
  promise: Promise<T>;
  resolve: (value: T) => void;
};

const mockSupabase = supabase as unknown as MockSupabase;
const mockReadPersistedSession = jest.mocked(readPersistedSession);
const mockVerifySessionUser = jest.mocked(verifySessionUser);
const mockLinking = Linking as unknown as {
  addEventListener: MockFunction;
  createURL: MockFunction;
  getInitialURL: MockFunction;
};
const actEnvironmentGlobal = globalThis as typeof globalThis & {
  IS_REACT_ACT_ENVIRONMENT?: boolean;
};
const originalActEnvironment = actEnvironmentGlobal.IS_REACT_ACT_ENVIRONMENT;

let appStateListeners: Set<(state: AppStateStatus) => void>;
let authStateChangeCallback: AuthStateChangeCallback | null;
let currentAuthValue: AuthValue | null;
let profileChangeCallback: (() => void) | null;
let profileDeleteCallback: ((payload: { old: { id: number } }) => void) | null;
let profileResponses: Promise<ProfileQueryResponse>[];
let renderer: ReactTestRenderer | null;

function createDeferred<T>(): Deferred<T> {
  let resolvePromise: ((value: T) => void) | null = null;
  const promise = new Promise<T>((resolve) => {
    resolvePromise = resolve;
  });

  return {
    promise,
    resolve: (value) => {
      if (!resolvePromise) {
        throw new Error('Deferred Promise wurde nicht initialisiert.');
      }

      resolvePromise(value);
    },
  };
}

function createSession(userId: string): Session {
  return {
    access_token: `access-${userId}`,
    expires_at: 2_000_000_000,
    expires_in: 3_600,
    refresh_token: `refresh-${userId}`,
    token_type: 'bearer',
    user: {
      app_metadata: {},
      aud: 'authenticated',
      created_at: '2026-08-26T00:00:00.000Z',
      email: `${userId}@example.com`,
      id: userId,
      user_metadata: {},
    } as User,
  };
}

function createProfile(
  userId: string,
  overrides: Partial<UserProfile> = {},
): UserProfile {
  return {
    created_at: '2026-08-26T00:00:00.000Z',
    display_name: `Profil ${userId}`,
    family_id: null,
    id: userId === 'user-a' ? 1 : 2,
    luggage_count: 0,
    member_type: 'brother',
    party_size: 1,
    role: 'user',
    sim_card_count: 0,
    updated_at: '2026-08-26T00:00:00.000Z',
    user_id: userId,
    ...overrides,
  };
}

function createPostgrestError(message: string): PostgrestError {
  return new PostgrestError({
    code: 'PGRST000',
    details: 'Testfehler',
    hint: '',
    message,
  });
}

function AuthProbe() {
  const authValue = useAuth();

  useEffect(() => {
    currentAuthValue = authValue;
  }, [authValue]);

  return null;
}

function getAuthValue() {
  if (!currentAuthValue) {
    throw new Error('AuthProvider wurde noch nicht gerendert.');
  }

  return currentAuthValue;
}

async function flushAsyncWork() {
  await new Promise<void>((resolve) => setTimeout(resolve, 0));
}

async function waitForCondition(condition: () => boolean) {
  for (let attempt = 0; attempt < 10; attempt += 1) {
    if (condition()) {
      return;
    }

    await act(async () => {
      await flushAsyncWork();
    });
  }

  throw new Error('Der erwartete Auth-Testzustand wurde nicht erreicht.');
}

async function renderAuthProvider() {
  await act(async () => {
    renderer = create(
      <AuthProvider>
        <AuthProbe />
      </AuthProvider>,
    );
    await flushAsyncWork();
  });
}

async function emitAuthState(session: Session | null, event: AuthChangeEvent = 'SIGNED_IN') {
  if (!authStateChangeCallback) {
    throw new Error('Auth-State-Callback wurde nicht registriert.');
  }

  await act(async () => {
    authStateChangeCallback?.(event, session);
    await flushAsyncWork();
  });
}

async function loadInitialProfile(profile: UserProfile) {
  const previousRequestCount = mockSupabase.from.mock.calls.length;
  profileResponses.push(Promise.resolve({ data: profile, error: null }));
  await emitAuthState(createSession(profile.user_id));
  await waitForCondition(
    () =>
      mockSupabase.from.mock.calls.length === previousRequestCount + 1 &&
      getAuthValue().profile?.user_id === profile.user_id,
  );
}

function emitAppResume() {
  for (const listener of appStateListeners) {
    listener('active');
  }
}

describe('AuthProvider profile synchronization', () => {
  beforeAll(() => {
    actEnvironmentGlobal.IS_REACT_ACT_ENVIRONMENT = true;
  });

  beforeEach(() => {
    appStateListeners = new Set();
    authStateChangeCallback = null;
    currentAuthValue = null;
    profileChangeCallback = null;
    profileDeleteCallback = null;
    profileResponses = [];
    renderer = null;

    jest.clearAllMocks();
    mockReadPersistedSession.mockResolvedValue(null);
    mockLinking.addEventListener.mockImplementation(() => ({ remove: jest.fn() }));
    mockLinking.createURL.mockImplementation(() => 'ziyara:///reset-password');
    mockLinking.getInitialURL.mockImplementation(() => Promise.resolve(null));
    jest
      .spyOn(AppState, 'addEventListener')
      .mockImplementation((_type, listener) => {
        appStateListeners.add(listener);

        return {
          remove: () => appStateListeners.delete(listener),
        } as NativeEventSubscription;
      });

    mockSupabase.auth.getSession.mockImplementation(() =>
      Promise.resolve({
        data: { session: null },
        error: null,
      }),
    );
    mockVerifySessionUser.mockReset().mockImplementation(() => Promise.resolve({
      data: { user: currentAuthValue?.session?.user ?? createSession('user-a').user }, error: null,
    }));
    mockSupabase.auth.onAuthStateChange.mockImplementation(
      (callback: AuthStateChangeCallback) => {
        authStateChangeCallback = callback;

        return {
          data: { subscription: { unsubscribe: jest.fn() } },
        };
      },
    );
    mockSupabase.auth.signInWithPassword.mockImplementation(() => Promise.resolve({ error: null }));
    mockSupabase.auth.signOut.mockImplementation(() => Promise.resolve({ error: null }));
    mockSupabase.auth.signUp.mockImplementation(() =>
      Promise.resolve({ data: { session: null, user: null }, error: null }),
    );
    mockSupabase.auth.resetPasswordForEmail.mockImplementation(() =>
      Promise.resolve({ data: {}, error: null }),
    );
    mockSupabase.auth.updateUser.mockImplementation(() =>
      Promise.resolve({ data: { user: null }, error: null }),
    );
    mockSupabase.functions.invoke.mockImplementation(() =>
      Promise.resolve({ data: { code: 'account_deleted' }, error: null }),
    );
    mockSupabase.removeChannel.mockImplementation(() => Promise.resolve('ok'));

    mockSupabase.from.mockImplementation((table: string) => {
      if (table !== 'profiles') {
        throw new Error(`Unerwartete Tabelle im Auth-Test: ${table}`);
      }

      const query = {
        abortSignal: jest.fn(),
        eq: jest.fn(),
        maybeSingle: jest.fn(),
        select: jest.fn(),
        single: jest.fn(),
        update: jest.fn(),
      };
      query.select.mockReturnValue(query);
      query.eq.mockReturnValue(query);
      query.abortSignal.mockReturnValue(query);
      query.update.mockImplementation((value: unknown) => {
        const profileUpdate = value as Partial<
          Pick<UserProfile, 'carry_on_count' | 'luggage_count' | 'party_size' | 'sim_card_count'>
        >;
        query.single.mockResolvedValue({
          data: createProfile('user-a', {
            ...(currentAuthValue?.profile ?? {}),
            ...profileUpdate,
          }),
          error: null,
        } as never);
        return query;
      });
      query.maybeSingle.mockImplementation(() => {
        const nextResponse = profileResponses.shift();

        if (!nextResponse) {
          throw new Error('Für den Profilabruf fehlt eine Testantwort.');
        }

        return nextResponse;
      });

      return query;
    });

    mockSupabase.channel.mockImplementation(() => {
      const channel: MockChannel = {
        on: jest.fn(),
        subscribe: jest.fn(),
      };
      channel.on.mockImplementation(
        (_type: string, filter: { event: string }, callback: () => void) => {
          if (filter.event === 'DELETE') profileDeleteCallback = callback;
          else profileChangeCallback = callback;
          return channel;
        },
      );
      channel.subscribe.mockReturnValue(channel);
      return channel;
    });
  });

  afterEach(async () => {
    if (renderer) {
      await act(async () => {
        renderer?.unmount();
      });
    }

    jest.restoreAllMocks();
  });

  afterAll(() => {
    actEnvironmentGlobal.IS_REACT_ACT_ENVIRONMENT = originalActEnvironment;
  });

  it('blockiert beim initialen Login bis das Profil geladen ist', async () => {
    const session = createSession('user-a');
    const profile = createProfile('user-a');
    const initialProfile = createDeferred<ProfileQueryResponse>();
    profileResponses.push(initialProfile.promise);
    mockSupabase.auth.signInWithPassword.mockImplementation(async () => {
      authStateChangeCallback?.('SIGNED_IN', session);
      return { error: null };
    });

    await renderAuthProvider();

    await act(async () => {
      await getAuthValue().signIn('user-a@example.com', 'Passwort123');
      await flushAsyncWork();
    });

    expect(getAuthValue()).toMatchObject({
      hasProfileError: false,
      isLoading: true,
      isRefreshing: false,
      profile: null,
      session,
    });

    await act(async () => {
      initialProfile.resolve({ data: profile, error: null });
      await flushAsyncWork();
    });

    expect(getAuthValue()).toMatchObject({
      hasProfileError: false,
      isAdmin: false,
      isLoading: false,
      isRefreshing: false,
      profile,
      profileRefreshError: null,
    });
  });

  it('startet ohne Session ohne Profilabfrage', async () => {
    await renderAuthProvider();

    expect(getAuthValue()).toMatchObject({
      isLoading: false,
      profile: null,
      session: null,
    });
    expect(mockSupabase.from).not.toHaveBeenCalled();
    expect(mockReadPersistedSession).not.toHaveBeenCalled();
  });

  it('prüft gespeicherte Tokens serverseitig, bevor Profil oder Inhalte freigegeben werden', async () => {
    const session = createSession('user-a');
    const verification = createDeferred<UserResponse>();
    mockSupabase.auth.getSession.mockImplementation(async () => ({ data: { session }, error: null }));
    mockVerifySessionUser.mockImplementationOnce(() => verification.promise);
    profileResponses.push(Promise.resolve({ data: createProfile('user-a'), error: null }));
    await renderAuthProvider();
    expect(getAuthValue()).toMatchObject({ isLoading: true, profile: null });
    expect(mockSupabase.from).not.toHaveBeenCalled();

    await act(async () => {
      verification.resolve({ data: { user: null }, error: new AuthApiError('User not found', 403, 'user_not_found') });
      await flushAsyncWork();
    });
    expect(getAuthValue()).toMatchObject({ isLoading: false, session: null, profile: null });
    expect(mockSupabase.auth.signOut).toHaveBeenCalledWith({ scope: 'local' });
    expect(mockSupabase.from).not.toHaveBeenCalled();
  });

  it('behält bei einer nicht erreichbaren Auth-Prüfung die Zugangsdaten und sperrt Inhalte zur Wiederholung', async () => {
    const session = createSession('user-a');
    mockSupabase.auth.getSession.mockImplementation(async () => ({ data: { session }, error: null }));
    mockVerifySessionUser.mockImplementationOnce(async () => ({
      data: { user: null }, error: new AuthRetryableFetchError('Offline', 0),
    }));
    await renderAuthProvider();
    await waitForCondition(() => getAuthValue().hasProfileError);
    expect(getAuthValue()).toMatchObject({ session, profile: null, isAdmin: false });
    expect(mockSupabase.auth.signOut).not.toHaveBeenCalled();
    expect(mockSupabase.from).not.toHaveBeenCalled();

    profileResponses.push(Promise.resolve({ data: createProfile('user-a'), error: null }));
    await act(async () => { await getAuthValue().refreshProfile(); });
    expect(getAuthValue()).toMatchObject({ hasProfileError: false, profile: createProfile('user-a') });
  });

  it('meldet ein Konto nach einer erfolgreich bestätigten fehlenden Profilzeile ab', async () => {
    await renderAuthProvider();
    profileResponses.push(Promise.resolve({ data: null, error: null }));
    await emitAuthState(createSession('user-a'));
    await waitForCondition(() => getAuthValue().session === null);
    expect(mockSupabase.auth.signOut).toHaveBeenCalledWith({ scope: 'local' });
    expect(getAuthValue().profile).toBeNull();
  });

  it('prüft das eigene gelöschte Profil unmittelbar über Realtime und ignoriert fremde Löschungen', async () => {
    const profile = createProfile('user-a');
    await renderAuthProvider();
    await loadInitialProfile(profile);
    const previousChecks = mockVerifySessionUser.mock.calls.length;
    await act(async () => { profileDeleteCallback?.({ old: { id: 999 } }); });
    expect(mockVerifySessionUser).toHaveBeenCalledTimes(previousChecks);
    mockVerifySessionUser.mockImplementationOnce(async () => ({
      data: { user: null }, error: new AuthApiError('User not found', 403, 'user_not_found'),
    }));
    await act(async () => {
      profileDeleteCallback?.({ old: { id: profile.id } });
      await flushAsyncWork();
    });
    expect(getAuthValue()).toMatchObject({ session: null, profile: null, isAdmin: false });
  });

  it('meldet ein inzwischen gelöschtes Konto bei App-Rückkehr auch ohne Realtime-Ereignis ab', async () => {
    await renderAuthProvider();
    await loadInitialProfile(createProfile('user-a'));
    mockVerifySessionUser.mockImplementationOnce(async () => ({
      data: { user: null }, error: new AuthApiError('User not found', 403, 'user_not_found'),
    }));
    await act(async () => { emitAppResume(); await flushAsyncWork(); });
    expect(getAuthValue()).toMatchObject({ session: null, profile: null });
  });

  it('hält die Anmeldung während alter Sessionbereinigung gesperrt und wartet mit einem neuen Login', async () => {
    await renderAuthProvider();
    await loadInitialProfile(createProfile('user-a'));
    const cleanup = createDeferred<{ error: null }>();
    mockSupabase.auth.signOut.mockImplementationOnce(() => cleanup.promise);
    mockVerifySessionUser.mockImplementationOnce(async () => ({
      data: { user: null }, error: new AuthApiError('User not found', 403, 'user_not_found'),
    }));
    await act(async () => { emitAppResume(); await flushAsyncWork(); });
    expect(getAuthValue()).toMatchObject({ session: null, profile: null, isLoading: true });

    let nextLogin: Promise<unknown> | undefined;
    await act(async () => {
      nextLogin = getAuthValue().signIn('user-b@example.com', 'Passwort123');
      await Promise.resolve();
    });
    expect(mockSupabase.auth.signInWithPassword).not.toHaveBeenCalled();

    const nextSession = createSession('user-b');
    profileResponses.push(Promise.resolve({ data: createProfile('user-b'), error: null }));
    mockSupabase.auth.signInWithPassword.mockImplementationOnce(async () => {
      authStateChangeCallback?.('SIGNED_IN', nextSession);
      return { error: null };
    });
    await act(async () => {
      cleanup.resolve({ error: null });
      await nextLogin;
      await flushAsyncWork();
    });
    await waitForCondition(() => getAuthValue().profile?.user_id === 'user-b');
    expect(getAuthValue()).toMatchObject({ session: nextSession, isLoading: false });
  });

  it('erkennt eine verpasste Kontolöschung beim Vordergrundabgleich nach 30 Sekunden', async () => {
    const originalState = AppState.currentState;
    AppState.currentState = 'active';
    try {
      const intervals = jest.spyOn(globalThis, 'setInterval');
      await renderAuthProvider();
      await loadInitialProfile(createProfile('user-a'));
      const poll = intervals.mock.calls.find(([, delay]) => delay === 30_000)?.[0];
      expect(typeof poll).toBe('function');
      mockVerifySessionUser.mockImplementationOnce(async () => ({
        data: { user: null }, error: new AuthApiError('User not found', 403, 'user_not_found'),
      }));
      await act(async () => {
        if (typeof poll === 'function') poll();
        await flushAsyncWork();
      });
      expect(getAuthValue()).toMatchObject({ session: null, profile: null });
    } finally {
      AppState.currentState = originalState;
    }
  });

  it('lässt eine verspätete Tokenablehnung nicht die erneuerte Anmeldung desselben Kontos löschen', async () => {
    const profile = createProfile('user-a');
    await renderAuthProvider();
    await loadInitialProfile(profile);
    const outdated = createDeferred<UserResponse>();
    mockVerifySessionUser.mockImplementationOnce(() => outdated.promise);
    await act(async () => { void getAuthValue().refreshProfile(); await Promise.resolve(); });
    profileResponses.push(Promise.resolve({ data: profile, error: null }));
    await emitAuthState({ ...createSession('user-a'), access_token: 'renewed-token' }, 'TOKEN_REFRESHED');
    await waitForCondition(() => !getAuthValue().isRefreshing);
    await act(async () => {
      outdated.resolve({ data: { user: null }, error: new AuthApiError('Session missing', 403, 'session_not_found') });
      await flushAsyncWork();
    });
    expect(getAuthValue().session?.access_token).toBe('renewed-token');
    expect(getAuthValue().profile).toEqual(profile);
    expect(mockSupabase.auth.signOut).not.toHaveBeenCalled();
  });

  it.each(['android', 'ios'] as const)(
    'erhält auf %s nach einer Pause die Anmeldung bei einem temporären Refreshfehler',
    async (platform) => {
      jest.replaceProperty(Platform, 'OS', platform);
      const storedSession = { ...createSession('user-a'), expires_at: 1 };
      const profile = createProfile('user-a');
      mockReadPersistedSession.mockResolvedValue(storedSession);
      mockSupabase.auth.getSession.mockImplementation(async () => {
        authStateChangeCallback?.('INITIAL_SESSION', null);
        return { data: { session: null }, error: new AuthRetryableFetchError('Offline', 0) };
      });
      await renderAuthProvider();
      await waitForCondition(() => getAuthValue().hasProfileError);

      expect(getAuthValue()).toMatchObject({ session: storedSession, profile: null, isAdmin: false });
      expect(mockSupabase.auth.signOut).not.toHaveBeenCalled();
      expect(mockSupabase.auth.setSession).not.toHaveBeenCalled();
      expect(mockVerifySessionUser).not.toHaveBeenCalled();
      expect(mockSupabase.from).not.toHaveBeenCalled();

      // Once the SDK refresh succeeds, retry the failed profile read automatically.
      profileResponses.push(Promise.resolve({ data: profile, error: null }));
      await emitAuthState(
        { ...createSession('user-a'), access_token: 'renewed-access' },
        'TOKEN_REFRESHED',
      );
      await waitForCondition(() => getAuthValue().profile?.user_id === 'user-a');
      expect(getAuthValue()).toMatchObject({ hasProfileError: false, isLoading: false, profile });
    },
  );

  it('lässt eine verspätete leere INITIAL_SESSION keine neuere Anmeldung überschreiben', async () => {
    const profile = createProfile('user-a');
    await renderAuthProvider();
    await loadInitialProfile(profile);
    await emitAuthState(null, 'INITIAL_SESSION');
    expect(getAuthValue()).toMatchObject({ profile, isLoading: false });
    expect(getAuthValue().session?.user.id).toBe('user-a');
  });

  it('erneuert Tokens ohne Profil, Adminrechte oder Navigation zwischenzeitlich zu verlieren', async () => {
    const profile = createProfile('user-a', { role: 'admin' });
    const refresh = createDeferred<ProfileQueryResponse>();
    await renderAuthProvider();
    await loadInitialProfile(profile);
    profileResponses.push(refresh.promise);

    await emitAuthState(
      { ...createSession('user-a'), access_token: 'renewed-access' },
      'TOKEN_REFRESHED',
    );
    await waitForCondition(() => getAuthValue().isRefreshing);
    expect(getAuthValue()).toMatchObject({ isAdmin: true, isLoading: false, profile });

    await act(async () => {
      refresh.resolve({ data: profile, error: null });
      await flushAsyncWork();
    });
  });

  it('stellt eine vom Server abgelehnte Session nicht aus dem Speicher wieder her', async () => {
    mockReadPersistedSession.mockResolvedValue(createSession('user-a'));
    mockSupabase.auth.getSession.mockImplementation(async () => ({
      data: { session: null },
      error: new AuthApiError('Refresh Token Not Found', 400, 'refresh_token_not_found'),
    }));

    await renderAuthProvider();
    expect(getAuthValue()).toMatchObject({ isLoading: false, session: null, isAdmin: false });
    expect(mockReadPersistedSession).not.toHaveBeenCalled();
    expect(mockSupabase.from).not.toHaveBeenCalled();
  });

  it.each(['SIGNED_OUT', 'SIGNED_IN'] as const)(
    'verwirft einen verspäteten Speicherstand nach %s',
    async (event) => {
      const stored = createDeferred<Session | null>();
      mockReadPersistedSession.mockReturnValue(stored.promise);
      mockSupabase.auth.getSession.mockImplementation(async () => ({
        data: { session: null },
        error: new AuthRetryableFetchError('Server vorübergehend nicht erreichbar', 503),
      }));
      await renderAuthProvider();
      expect(mockReadPersistedSession).toHaveBeenCalledTimes(1);

      const nextSession = event === 'SIGNED_IN' ? createSession('user-b') : null;
      if (nextSession) {
        profileResponses.push(Promise.resolve({ data: createProfile('user-b'), error: null }));
      }
      await emitAuthState(nextSession, event);
      await act(async () => {
        stored.resolve(createSession('user-a'));
        await flushAsyncWork();
      });
      expect(getAuthValue().session).toEqual(nextSession);
    },
  );

  it('behandelt einen abgelehnten Session-Start ohne unbehandeltes Promise', async () => {
    mockSupabase.auth.getSession.mockImplementation(() =>
      Promise.reject(new Error('Speicher nicht verfügbar')),
    );
    await renderAuthProvider();
    expect(getAuthValue()).toMatchObject({ isLoading: false, session: null });
  });

  it('behält Profil und Navigation während App-Resume erhalten', async () => {
    const profile = createProfile('user-a');
    const refresh = createDeferred<ProfileQueryResponse>();

    await renderAuthProvider();
    await loadInitialProfile(profile);
    expect(mockSupabase.from).toHaveBeenCalledTimes(1);
    expect(profileChangeCallback).not.toBeNull();
    profileResponses.push(refresh.promise);

    await act(async () => {
      emitAppResume();
      await Promise.resolve();
    });

    expect(mockSupabase.from).toHaveBeenCalledTimes(2);

    expect(getAuthValue()).toMatchObject({
      isLoading: false,
      isRefreshing: true,
      profile,
      profileRefreshError: null,
    });

    await act(async () => {
      refresh.resolve({ data: profile, error: null });
      await flushAsyncWork();
    });

    expect(getAuthValue()).toMatchObject({
      isLoading: false,
      isRefreshing: false,
      profile,
      profileRefreshError: null,
    });
  });

  it('teilt parallele Profilprüfungen und übernimmt nach einem Änderungssignal die neue Rolle', async () => {
    const initial = createProfile('user-a', { role: 'admin' });
    const updated = createProfile('user-a', { role: 'user' });
    const slow = createDeferred<ProfileQueryResponse>();
    await renderAuthProvider();
    await loadInitialProfile(initial);
    const previous = mockVerifySessionUser.mock.calls.length;
    profileResponses.push(slow.promise, Promise.resolve({ data: updated, error: null }));
    await act(async () => {
      void getAuthValue().refreshProfile();
      emitAppResume();
      await flushAsyncWork();
    });
    expect(mockVerifySessionUser).toHaveBeenCalledTimes(previous + 1);
    await act(async () => {
      profileChangeCallback?.();
      profileChangeCallback?.();
      slow.resolve({ data: initial, error: null });
      await flushAsyncWork();
    });
    expect(mockVerifySessionUser).toHaveBeenCalledTimes(previous + 2);
    expect(getAuthValue().isAdmin).toBe(false);
  });

  it('übernimmt einen erfolgreichen Profilrefresh ohne blockierendes Laden', async () => {
    const profile = createProfile('user-a');
    const refreshedProfile = createProfile('user-a', { display_name: 'Aktualisiertes Profil' });
    const refresh = createDeferred<ProfileQueryResponse>();

    await renderAuthProvider();
    await loadInitialProfile(profile);
    profileResponses.push(refresh.promise);

    await act(async () => {
      void getAuthValue().refreshProfile();
      await Promise.resolve();
    });

    expect(getAuthValue()).toMatchObject({
      isLoading: false,
      isRefreshing: true,
      profile,
      profileRefreshError: null,
    });

    await act(async () => {
      refresh.resolve({ data: refreshedProfile, error: null });
      await flushAsyncWork();
    });

    expect(getAuthValue()).toMatchObject({
      isLoading: false,
      isRefreshing: false,
      profile: refreshedProfile,
      profileRefreshError: null,
    });
  });

  it('behält das Profil bei einem fehlgeschlagenen Hintergrundrefresh', async () => {
    const profile = createProfile('user-a');
    const refresh = createDeferred<ProfileQueryResponse>();

    await renderAuthProvider();
    await loadInitialProfile(profile);
    expect(mockSupabase.from).toHaveBeenCalledTimes(1);
    profileResponses.push(refresh.promise);

    await act(async () => {
      emitAppResume();
      await Promise.resolve();
    });
    await act(async () => {
      refresh.resolve({ data: null, error: createPostgrestError('Netzwerkfehler') });
      await flushAsyncWork();
    });

    expect(getAuthValue()).toMatchObject({
      hasProfileError: false,
      isLoading: false,
      isRefreshing: false,
      profile,
    });
    expect(getAuthValue().profileRefreshError?.message).toBe('Netzwerkfehler');
  });

  it('übernimmt Rollenänderungen aus Realtime ohne das bestehende Profil zu löschen', async () => {
    const profile = createProfile('user-a');
    const adminProfile = createProfile('user-a', { role: 'admin' });
    const refresh = createDeferred<ProfileQueryResponse>();

    await renderAuthProvider();
    await loadInitialProfile(profile);
    expect(mockSupabase.from).toHaveBeenCalledTimes(1);
    expect(profileChangeCallback).not.toBeNull();
    profileResponses.push(refresh.promise);

    await act(async () => {
      profileChangeCallback?.();
      await Promise.resolve();
    });

    expect(mockSupabase.from).toHaveBeenCalledTimes(2);

    expect(getAuthValue()).toMatchObject({
      isAdmin: false,
      isLoading: false,
      isRefreshing: true,
      profile,
    });

    await act(async () => {
      refresh.resolve({ data: adminProfile, error: null });
      await flushAsyncWork();
    });

    expect(getAuthValue()).toMatchObject({
      isAdmin: true,
      isLoading: false,
      isRefreshing: false,
      profile: adminProfile,
    });
  });

  it('entfernt alte Profildaten bei Benutzerwechsel und Logout sofort', async () => {
    const firstProfile = createProfile('user-a', { role: 'admin' });
    const secondSession = createSession('user-b');
    const secondProfile = createProfile('user-b');
    const switchedProfile = createDeferred<ProfileQueryResponse>();

    await renderAuthProvider();
    await loadInitialProfile(firstProfile);
    expect(mockSupabase.from).toHaveBeenCalledTimes(1);
    profileResponses.push(switchedProfile.promise);

    await emitAuthState(secondSession);
    await waitForCondition(() => mockSupabase.from.mock.calls.length === 2);

    expect(getAuthValue()).toMatchObject({
      isAdmin: false,
      isLoading: true,
      profile: null,
      session: secondSession,
    });

    await act(async () => {
      switchedProfile.resolve({ data: secondProfile, error: null });
      await flushAsyncWork();
    });

    expect(getAuthValue()).toMatchObject({
      isLoading: false,
      profile: secondProfile,
    });

    await act(async () => {
      await getAuthValue().signOut();
    });

    expect(mockSupabase.auth.signOut).toHaveBeenCalledWith({ scope: 'local' });
    expect(getAuthValue()).toMatchObject({
      hasProfileError: false,
      isAdmin: false,
      isLoading: false,
      isRefreshing: false,
      profile: null,
      profileRefreshError: null,
      session: null,
    });
  });

  it('erlaubt bei einem initialen Profilfehler die lokale Abmeldung zur Anmeldung', async () => {
    profileResponses.push(
      Promise.resolve({ data: null, error: createPostgrestError('JWT abgelehnt') }),
    );

    await renderAuthProvider();
    await emitAuthState(createSession('user-a'));
    await waitForCondition(() => getAuthValue().hasProfileError);

    expect(getAuthValue().profileRefreshError?.message).toBe('JWT abgelehnt');

    await act(async () => {
      await expect(getAuthValue().signOut()).resolves.toEqual({ error: null });
      await flushAsyncWork();
    });

    expect(mockSupabase.auth.signOut).toHaveBeenCalledWith({ scope: 'local' });
    expect(getAuthValue()).toMatchObject({
      hasProfileError: false,
      isLoading: false,
      profile: null,
      session: null,
    });
  });

  it('fordert einen Recovery-Link mit der dedizierten Deep-Link-Route an', async () => {
    await renderAuthProvider();

    await act(async () => {
      await getAuthValue().requestPasswordReset('user-a@example.com');
    });

    expect(mockLinking.createURL).toHaveBeenCalledWith('/reset-password');
    expect(mockSupabase.auth.resetPasswordForEmail).toHaveBeenCalledWith(
      'user-a@example.com',
      { redirectTo: 'ziyara:///reset-password' },
    );
  });

  it('ignoriert normale Login-Links und aktiviert nur eine Recovery-Session', async () => {
    const recoverySession = createSession('user-a');
    const profile = createProfile('user-a');
    mockSupabase.auth.setSession.mockImplementation(() =>
      Promise.resolve({
        data: { session: recoverySession, user: recoverySession.user },
        error: null,
      }),
    );

    await renderAuthProvider();

    await act(async () => {
      expect(
        await getAuthValue().handlePasswordRecoveryUrl(
          'ziyara:///login#access_token=login&refresh_token=refresh&type=recovery',
        ),
      ).toBe(false);
    });
    expect(mockSupabase.auth.setSession).not.toHaveBeenCalled();

    profileResponses.push(Promise.resolve({ data: profile, error: null }));
    await act(async () => {
      expect(
        await getAuthValue().handlePasswordRecoveryUrl(
          'ziyara:///reset-password#access_token=recovery-access&refresh_token=recovery-refresh&type=recovery',
        ),
      ).toBe(true);
      await flushAsyncWork();
    });
    await waitForCondition(() => getAuthValue().profile?.user_id === 'user-a');

    expect(mockSupabase.auth.setSession).toHaveBeenCalledWith({
      access_token: 'recovery-access',
      refresh_token: 'recovery-refresh',
    });
    expect(getAuthValue()).toMatchObject({
      passwordRecoveryStatus: 'ready',
      session: recoverySession,
    });
  });

  it('prüft denselben Einmal-Link bei doppelter Zustellung nur einmal', async () => {
    const url = 'ziyara:///reset-password?type=recovery&token_hash=one-time-token';
    const session = createSession('user-a');
    const initialUrl = createDeferred<string>();
    const verified = createDeferred<{ data: { session: Session }; error: null }>();
    mockLinking.getInitialURL.mockReturnValueOnce(initialUrl.promise);
    mockSupabase.auth.verifyOtp.mockReturnValueOnce(verified.promise);
    profileResponses.push(Promise.resolve({ data: createProfile('user-a'), error: null }));
    await renderAuthProvider();

    const [, onUrl] = mockLinking.addEventListener.mock.calls[0] as unknown as [
      string,
      (event: { url: string }) => void,
    ];
    await act(async () => {
      onUrl({ url });
      onUrl({ url });
      initialUrl.resolve(url);
      await flushAsyncWork();
    });
    expect(getAuthValue().passwordRecoveryStatus).toBe('processing');
    expect(mockSupabase.auth.verifyOtp).toHaveBeenCalledTimes(1);

    await act(async () => {
      verified.resolve({ data: { session }, error: null });
      await flushAsyncWork();
      onUrl({ url });
    });
    expect(mockSupabase.auth.verifyOtp).toHaveBeenCalledTimes(1);
    expect(getAuthValue().passwordRecoveryStatus).toBe('ready');
  });

  it('öffnet denselben Link nach einem abgebrochenen iOS-Request erneut', async () => {
    const url = 'ziyara:///reset-password#access_token=access&refresh_token=refresh&type=recovery';
    const session = createSession('user-a');
    mockLinking.getInitialURL.mockResolvedValueOnce(url as never);
    mockSupabase.auth.setSession
      .mockResolvedValueOnce({
        data: { session: null },
        error: new AuthRetryableFetchError(
          'fetch failed: UnexpectedException: cancelled (at ExpoModulesCore/Promise.swift:56)',
          0,
        ),
      } as never)
      .mockResolvedValueOnce({ data: { session }, error: null } as never);
    profileResponses.push(Promise.resolve({ data: createProfile('user-a'), error: null }));
    await renderAuthProvider();

    expect(getAuthValue().passwordRecoveryStatus).toBe('retryable');

    await act(async () => {
      await expect(getAuthValue().retryPasswordRecovery()).resolves.toBe(true);
      await flushAsyncWork();
    });
    expect(mockSupabase.auth.setSession).toHaveBeenCalledTimes(2);
    expect(getAuthValue()).toMatchObject({ passwordRecoveryStatus: 'ready', session });
  });

  it('fängt auch eine abgewiesene Anfrage auf, wenn die App bereits geöffnet ist', async () => {
    mockSupabase.auth.verifyOtp.mockRejectedValueOnce(new Error('Network request failed') as never);
    await renderAuthProvider();

    const [, onUrl] = mockLinking.addEventListener.mock.calls[0] as unknown as [
      string,
      (event: { url: string }) => void,
    ];
    await act(async () => {
      onUrl({ url: 'ziyara:///reset-password?token_hash=one-time-token&type=recovery' });
      await flushAsyncWork();
    });

    expect(getAuthValue().passwordRecoveryStatus).toBe('retryable');
    expect(getAuthValue().session).toBeNull();
  });

  it('setzt das Recovery-Passwort und entfernt anschließend die lokale Session', async () => {
    const recoverySession = createSession('user-a');
    mockSupabase.auth.setSession.mockImplementation(() =>
      Promise.resolve({
        data: { session: recoverySession, user: recoverySession.user },
        error: null,
      }),
    );

    await renderAuthProvider();
    profileResponses.push(
      Promise.resolve({ data: createProfile('user-a'), error: null }),
    );
    await act(async () => {
      await getAuthValue().handlePasswordRecoveryUrl(
        'ziyara:///reset-password#access_token=access&refresh_token=refresh&type=recovery',
      );
      await flushAsyncWork();
    });
    await waitForCondition(() => getAuthValue().passwordRecoveryStatus === 'ready');

    await act(async () => {
      expect(await getAuthValue().completePasswordRecovery('NeuesPasswort123')).toEqual({
        error: null,
      });
      await flushAsyncWork();
    });

    expect(mockSupabase.auth.updateUser).toHaveBeenCalledWith({
      password: 'NeuesPasswort123',
    });
    expect(mockSupabase.auth.signOut).toHaveBeenCalledWith({ scope: 'global' });
    expect(getAuthValue()).toMatchObject({
      passwordRecoveryStatus: 'idle',
      profile: null,
      session: null,
    });
  });

  it('löscht nur über die serverseitig authentifizierte Funktion und räumt lokal auf', async () => {
    await renderAuthProvider();
    await loadInitialProfile(createProfile('user-a'));

    await act(async () => {
      expect(await getAuthValue().deleteAccount()).toEqual({
        code: null,
        error: null,
      });
      await flushAsyncWork();
    });

    expect(mockSupabase.functions.invoke).toHaveBeenCalledWith('delete-account', {
      body: {},
      method: 'POST',
    });
    expect(mockSupabase.auth.signOut).toHaveBeenCalledWith({ scope: 'local' });
    expect(getAuthValue()).toMatchObject({ profile: null, session: null });
  });

  it('behält die Session bei und meldet die Last-Admin-Ablehnung gezielt', async () => {
    const session = createSession('user-a');
    mockSupabase.functions.invoke.mockImplementation(() =>
      Promise.resolve({
        data: null,
        error: new FunctionsHttpError({
          json: async () => ({ code: 'last_admin' }),
        }),
      }),
    );

    await renderAuthProvider();
    await loadInitialProfile(createProfile('user-a', { role: 'admin' }));

    await act(async () => {
      const result = await getAuthValue().deleteAccount();
      expect(result.code).toBe('last_admin');
      expect(result.error).toBeInstanceOf(FunctionsHttpError);
    });

    expect(mockSupabase.auth.signOut).not.toHaveBeenCalled();
    expect(getAuthValue()).toMatchObject({
      isAdmin: true,
      session,
    });
  });

  it('führt Registrierung sowie verifizierte Kontoänderungen über Supabase Auth aus', async () => {
    await renderAuthProvider();

    await act(async () => {
      await expect(
        getAuthValue().signUp(
          'Testprofil',
          'Nachname',
          32,
          'new@example.com',
          'Passwort123',
          'sister',
          3,
          3,
          2,
          [{ name: 'Kind', surname: 'Nachname', birth_date: '2020-02-29', age: 6 }, { name: 'Weiteres', surname: 'Nachname', birth_date: '2018-03-24', age: 8 }],
          '1994-01-01',
          0,
        ),
      ).resolves.toEqual({ error: null, requiresEmailConfirmation: true });
    });
    expect(mockSupabase.auth.signUp).toHaveBeenCalledWith({
      email: 'new@example.com',
      options: {
        data: {
          age: 32,
          display_name: 'Testprofil Nachname',
          name: 'Testprofil',
          surname: 'Nachname',
          carry_on_count: 0,
          luggage_count: 3,
          member_type: 'sister',
          party_size: 3,
          sim_card_count: 2,
          family_members: [{ name: 'Kind', surname: 'Nachname', birth_date: '2020-02-29', age: 6 }, { name: 'Weiteres', surname: 'Nachname', birth_date: '2018-03-24', age: 8 }],
          birth_date: '1994-01-01',
        },
      },
      password: 'Passwort123',
    });

    await loadInitialProfile(createProfile('user-a'));
    await act(async () => {
      await expect(getAuthValue().changeEmail('Alt12345', 'neu@example.com')).resolves.toEqual({
        error: null,
      });
      await expect(getAuthValue().changePassword('Alt12345', 'Neu12345')).resolves.toEqual({
        error: null,
      });
      await expect(getAuthValue().updatePartySize(4)).resolves.toEqual({ error: null });
    });

    expect(getAuthValue().profile?.party_size).toBe(4);

    await act(async () => {
      await expect(getAuthValue().updateLuggageCount(4)).resolves.toEqual({ error: null });
    });

    await act(async () => {
      await expect(getAuthValue().updateCarryOnCount(0)).resolves.toEqual({ error: null });
    });

    await act(async () => {
      await expect(getAuthValue().updateSimCardCount(3)).resolves.toEqual({ error: null });
    });

    expect(mockSupabase.auth.signInWithPassword).toHaveBeenCalledWith({
      email: 'user-a@example.com',
      password: 'Alt12345',
    });
    expect(mockSupabase.auth.updateUser).toHaveBeenCalledWith({ email: 'neu@example.com' });
    expect(mockSupabase.auth.updateUser).toHaveBeenCalledWith({ password: 'Neu12345' });
    expect(getAuthValue().profile?.party_size).toBe(4);
    expect(getAuthValue().profile?.carry_on_count).toBe(0);
    expect(getAuthValue().profile?.luggage_count).toBe(4);
    expect(getAuthValue().profile?.sim_card_count).toBe(3);
  });

  it('lehnt kontoabhängige Aktionen ohne Session lokal ab', async () => {
    await renderAuthProvider();

    await expect(getAuthValue().changeEmail('Alt12345', 'neu@example.com')).rejects.toThrow(
      'Das Konto hat keine E-Mail-Adresse.',
    );
    await expect(getAuthValue().changePassword('Alt12345', 'Neu12345')).rejects.toThrow(
      'Das Konto hat keine E-Mail-Adresse.',
    );
    await expect(getAuthValue().completePasswordRecovery('Neu12345')).rejects.toThrow(
      'Es ist keine gültige Recovery-Session aktiv.',
    );
    await expect(getAuthValue().updatePartySize(2)).rejects.toThrow(
      'Für die Änderung ist eine Anmeldung erforderlich.',
    );
    await expect(getAuthValue().updateLuggageCount(2)).rejects.toThrow(
      'Für die Änderung ist eine Anmeldung erforderlich.',
    );
    await expect(getAuthValue().updateSimCardCount(2)).rejects.toThrow(
      'Für die Änderung ist eine Anmeldung erforderlich.',
    );
    await expect(getAuthValue().deleteAccount()).resolves.toMatchObject({
      code: 'unauthorized',
      error: expect.any(Error),
    });
    expect(mockSupabase.functions.invoke).not.toHaveBeenCalled();
  });

  it('meldet abgelaufene und unvollständige Recovery-Links als nicht blockierenden Fehler', async () => {
    await renderAuthProvider();

    await act(async () => {
      await expect(
        getAuthValue().handlePasswordRecoveryUrl(
          'ziyara:///reset-password#error_code=otp_expired&error_description=Abgelaufen',
        ),
      ).resolves.toBe(true);
    });
    expect(getAuthValue()).toMatchObject({
      passwordRecoveryStatus: 'error',
    });
    await expect(getAuthValue().retryPasswordRecovery()).resolves.toBe(false);

    mockSupabase.auth.setSession.mockResolvedValueOnce({
      data: { session: null, user: null },
      error: null,
    } as never);
    await act(async () => {
      await getAuthValue().handlePasswordRecoveryUrl(
        'ziyara:///reset-password#access_token=access&refresh_token=refresh&type=recovery',
      );
    });
    expect(getAuthValue().passwordRecoveryStatus).toBe('error');
  });

  it('behandelt nicht bestätigte Löschantworten als Fehler und behält die Session', async () => {
    mockSupabase.functions.invoke.mockResolvedValueOnce({
      data: { code: 'unexpected' },
      error: null,
    } as never);
    await renderAuthProvider();
    await loadInitialProfile(createProfile('user-a'));

    await expect(getAuthValue().deleteAccount()).resolves.toMatchObject({
      code: 'deletion_failed',
      error: expect.any(Error),
    });
    expect(getAuthValue().session?.user.id).toBe('user-a');
    expect(mockSupabase.auth.signOut).not.toHaveBeenCalled();
  });
});
