import { PostgrestError } from '@supabase/supabase-js';
import {
  createContext,
  type PropsWithChildren,
  useCallback,
  useContext,
  useEffect,
  useMemo,
  useRef,
  useState,
} from 'react';
import { useCoalescedRead } from '@/features/network/coalesced-read';
import { watchTravelSnapshot } from '@/features/network/watch-travel-snapshot';

import type {
  OrganizationGroup,
  OrganizationGroupLocationRequest,
  OrganizationGroupMember,
} from '@/domain/database';
import { useAuth } from '@/features/auth/auth-context';
import { supabase } from '@/features/auth/supabase';
import {
  getOriginalErrorMessage,
  getSupabaseReadFailureKind,
  type SupabaseReadFailureKind,
  withSupabaseReadTimeout,
} from '@/features/network/supabase-read';
import {
  buildTripGroupStates,
  shouldRetryTripGroupMutationAfterSessionRefresh,
  type TripGroupState,
} from '@/features/trip-groups/trip-group-state';

type SyncState = 'error' | 'loading' | 'ready' | 'refreshing';

type TripGroupActionResult = {
  error: PostgrestError | null;
  pushFailed?: boolean;
};

export type SaveTripGroupInput = {
  groupId: number | null;
  leaderUserIds: string[];
  memberUserIds: string[];
  familyIds: number[];
  name: string;
};

export type TripGroupLocationResponseInput = {
  accuracyMeters: number | null;
  latitude: number | null;
  longitude: number | null;
  requestId: number;
  share: boolean;
};

type TripGroupContextValue = {
  deleteGroup: (groupId: number) => Promise<TripGroupActionResult>;
  groupCount: number;
  groups: TripGroupState[];
  hasSyncError: boolean;
  isLoading: boolean;
  isRefreshing: boolean;
  refresh: () => Promise<void>;
  requestLeaderLocation: (
    groupId: number,
    leaderUserId: string,
  ) => Promise<TripGroupActionResult>;
  respondToLocationRequest: (
    input: TripGroupLocationResponseInput,
  ) => Promise<TripGroupActionResult>;
  saveGroup: (input: SaveTripGroupInput) => Promise<TripGroupActionResult>;
  syncErrorMessage: string | null;
  syncErrorKind: SupabaseReadFailureKind | null;
};

type TripGroupSnapshot = {
  count: number;
  groups: OrganizationGroup[];
  locationRequests: OrganizationGroupLocationRequest[];
  members: OrganizationGroupMember[];
};

const emptySnapshot: TripGroupSnapshot = {
  count: 0,
  groups: [],
  locationRequests: [],
  members: [],
};
let nextChannelId = 0;
const TripGroupContext = createContext<TripGroupContextValue | null>(null);

type GroupView = 'home' | 'members' | 'admin' | 'count';
async function readGroupSnapshot(userId: string, view: GroupView, allGroups: boolean): Promise<TripGroupSnapshot> {
  if (view === 'count') {
    const { count, error } = await withSupabaseReadTimeout((signal) =>
      supabase.from('organization_groups').select('id', { head: true, count: 'exact' }).abortSignal(signal));
    if (error) throw error;
    return { ...emptySnapshot, count: count ?? 0 };
  }
  // At most one membership per account. Home needs only its own row,
  // including for an administrator who is travelling as a group leader.
  const own = allGroups ? null : await withSupabaseReadTimeout((signal) =>
    supabase.rpc('get_organization_group_members').eq('user_id', userId).abortSignal(signal));
  if (own?.error) throw own.error;
  const groupIds = own?.data?.map((row) => row.group_id) ?? [];
  if (!allGroups && !groupIds.length) return emptySnapshot;
  const none = { data: [], error: null };
  const [groupsResult, membersResult, requestsResult] = await Promise.all([
    withSupabaseReadTimeout((signal) => {
      const query = supabase.from('organization_groups').select('id, name, created_at, updated_at').order('name');
      return (allGroups ? query : query.in('id', groupIds)).abortSignal(signal);
    }),
    allGroups || view === 'members' ? withSupabaseReadTimeout((signal) => {
      const query = supabase.rpc('get_organization_group_members');
      return (allGroups ? query : query.in('group_id', groupIds)).abortSignal(signal);
    }) : own ?? none,
    allGroups || own?.data?.some((member) => member.is_leader) ? withSupabaseReadTimeout((signal) => {
      const query = supabase.from('organization_group_location_requests').select(
        'id, group_id, leader_user_id, status, requested_at, responded_at, latitude, longitude, accuracy_meters, location_expires_at');
      return (allGroups ? query : query.eq('leader_user_id', userId)).abortSignal(signal);
    }) : none,
  ]);

  if (groupsResult.error) throw groupsResult.error;
  if (membersResult.error) throw membersResult.error;
  if (requestsResult.error) throw requestsResult.error;
  const groups = groupsResult.data ?? [];
  return { groups, count: groups.length, locationRequests: requestsResult.data ?? [], members: membersResult.data ?? [] };
}

export function TripGroupProvider({ children, view = 'home' }: PropsWithChildren<{
  view?: GroupView;
}>) {
  const { isLoading: isAuthLoading, isAdmin, session } = useAuth();
  const userId = session?.user.id ?? null;
  const userIdRef = useRef(userId);
  const [snapshot, setSnapshot] = useState<TripGroupSnapshot>(emptySnapshot);
  const [syncedScope, setSyncedScope] = useState<string | null>(null);
  const [syncState, setSyncState] = useState<SyncState>('loading');
  const [syncErrorMessage, setSyncErrorMessage] = useState<string | null>(null);
  const [syncErrorKind, setSyncErrorKind] = useState<
    SupabaseReadFailureKind | null
  >(null);
  const stateVersion = useRef(0);
  const syncedScopeRef = useRef<string | null>(null);
  const allGroups = isAdmin && view === 'admin';
  const scope = userId ? `${userId}:${isAdmin}:${view}` : null;
  const currentScope = useRef(scope);

  useEffect(() => {
    userIdRef.current = userId;
    currentScope.current = scope;
  }, [scope, userId]);

  const load = useCallback(async () => {
    if (currentScope.current !== scope) return;
    const requestVersion = ++stateVersion.current;

    if (!userId) {
      setSnapshot(emptySnapshot);
      syncedScopeRef.current = scope;
      setSyncedScope(scope);
      setSyncErrorMessage(null);
      setSyncErrorKind(null);
      setSyncState('ready');
      return;
    }

    setSyncState((current) =>
      syncedScopeRef.current === scope && current !== 'loading'
        ? 'refreshing'
        : 'loading'
    );

    try {
      const next = await readGroupSnapshot(userId, view, allGroups);

      if (
        requestVersion === stateVersion.current && userIdRef.current === userId
      ) {
        setSnapshot(next);
        syncedScopeRef.current = scope;
        setSyncedScope(scope);
        setSyncErrorMessage(null);
        setSyncErrorKind(null);
        setSyncState('ready');
      }
    } catch (error) {
      if (
        requestVersion === stateVersion.current && userIdRef.current === userId
      ) {
        if (syncedScopeRef.current !== scope) setSnapshot(emptySnapshot);
        syncedScopeRef.current = scope;
        setSyncedScope(scope);
        setSyncErrorMessage(getOriginalErrorMessage(error));
        setSyncErrorKind(getSupabaseReadFailureKind(error));
        setSyncState('error');
      }
    }
  }, [allGroups, scope, userId, view]);
  const reads = useCoalescedRead(load);
  const { refresh } = reads;

  useEffect(() => {
    if (isAuthLoading || !scope) return;
    const channel = supabase.channel(`trip-groups:${scope}:${++nextChannelId}`);
    const stop = watchTravelSnapshot(channel, view === 'count' ? ['organization_groups'] : [
      'organization_groups',
      view === 'home' ? { table: 'organization_group_members', filter: `user_id=eq.${userId}` } : 'organization_group_members',
      allGroups ? 'organization_group_location_requests' :
        { table: 'organization_group_location_requests', filter: `leader_user_id=eq.${userId}` },
    ], refresh);
    return () => {
      stop();
      stateVersion.current += 1;
      reads.reset();
      void supabase.removeChannel(channel);
    };
  }, [allGroups, isAuthLoading, reads, refresh, scope, userId, view]);

  useEffect(() => {
    const deadlines = snapshot.locationRequests.flatMap((request) =>
      request.location_expires_at
        ? [Date.parse(request.location_expires_at)]
        : []
    );
    if (deadlines.length === 0) return;
    const timeout = setTimeout(() =>
      setSnapshot((current) => ({
        ...current,
        locationRequests: current.locationRequests.filter((request) =>
          !request.location_expires_at ||
          Date.parse(request.location_expires_at) > Date.now()
        ),
      })), Math.max(0, Math.min(...deadlines) - Date.now()));
    return () => clearTimeout(timeout);
  }, [snapshot.locationRequests]);

  const runMutation = useCallback(
    async (action: () => PromiseLike<{ error: PostgrestError | null }>) => {
      let result = await action();

      if (
        result.error &&
        shouldRetryTripGroupMutationAfterSessionRefresh(result.error) &&
        userIdRef.current === userId
      ) {
        try {
          const refreshedSession = await supabase.auth.refreshSession();
          if (
            !refreshedSession.error &&
            refreshedSession.data.session?.user.id === userId &&
            userIdRef.current === userId
          ) {
            result = await action();
          }
        } catch {
          // Return the original RPC error below if the session cannot be refreshed.
        }
      }

      if (currentScope.current === scope) await refresh(true);
      return { error: result.error };
    },
    [refresh, scope, userId],
  );

  const saveGroup = useCallback(
    (input: SaveTripGroupInput) => {
      return runMutation(() =>
        supabase.rpc('admin_save_organization_group', {
          p_group_id: input.groupId,
          p_leader_user_ids: input.leaderUserIds,
          p_member_user_ids: input.memberUserIds,
          p_family_ids: input.familyIds,
          p_name: input.name,
        })
      );
    },
    [runMutation],
  );

  const deleteGroup = useCallback(
    (groupId: number) =>
      runMutation(() =>
        supabase.rpc('admin_delete_organization_group', { p_group_id: groupId })
      ),
    [runMutation],
  );

  const requestLeaderLocation = useCallback(
    async (groupId: number, leaderUserId: string): Promise<TripGroupActionResult> => {
      let requestId: number | null = null;
      const result = await runMutation(async () => {
        const saved = await supabase.rpc('admin_request_organization_group_location', {
          p_group_id: groupId,
          p_leader_user_id: leaderUserId,
        });
        requestId = saved.data?.id ?? null;
        return saved;
      });
      if (result.error) return result;

      // A push failure must never recreate or roll back the saved consent request.
      if (requestId === null || userIdRef.current !== userId) {
        return { error: null, pushFailed: true };
      }
      try {
        const push = await supabase.functions.invoke('dispatch-group-location', {
          body: { requestId },
        });
        return {
          error: null,
          pushFailed: Boolean(push.error) || push.data?.code !== 'processed' || push.data?.pushFailed !== false,
        };
      } catch {
        return { error: null, pushFailed: true };
      }
    },
    [runMutation, userId],
  );

  const respondToLocationRequest = useCallback(
    (input: TripGroupLocationResponseInput) =>
      runMutation(() =>
        supabase.rpc('respond_to_organization_group_location', {
          p_accuracy_meters: input.accuracyMeters,
          p_latitude: input.latitude,
          p_longitude: input.longitude,
          p_request_id: input.requestId,
          p_share: input.share,
        })
      ),
    [runMutation],
  );

  const groups = useMemo(
    () =>
      syncedScope === scope
        ? buildTripGroupStates(
          snapshot.groups,
          snapshot.members,
          snapshot.locationRequests,
          userId,
        )
        : [],
    [userId, scope, snapshot, syncedScope],
  );
  const value = useMemo<TripGroupContextValue>(
    () => ({
      deleteGroup,
      groups,
      groupCount: syncedScope === scope ? snapshot.count : 0,
      hasSyncError: syncedScope === scope && syncState === 'error',
      isLoading: isAuthLoading ||
        (scope !== null && (syncedScope !== scope || syncState === 'loading')),
      isRefreshing: syncState === 'refreshing',
      refresh,
      requestLeaderLocation,
      respondToLocationRequest,
      saveGroup,
      syncErrorMessage,
      syncErrorKind,
    }),
    [
      deleteGroup,
      groups,
      isAuthLoading,
      refresh,
      requestLeaderLocation,
      respondToLocationRequest,
      saveGroup,
      snapshot.count,
      scope,
      syncedScope,
      syncErrorMessage,
      syncErrorKind,
      syncState,
    ],
  );

  return (
    <TripGroupContext.Provider value={value}>
      {children}
    </TripGroupContext.Provider>
  );
}

export function useTripGroups() {
  const context = useContext(TripGroupContext);
  if (!context) {
    throw new Error('useTripGroups must be used inside TripGroupProvider.');
  }
  return context;
}
