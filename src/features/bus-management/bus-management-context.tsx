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
  AdminTripBusMember,
  Trip,
  TripBus,
  TripParticipant,
} from '@/domain/database';
import { useAuth } from '@/features/auth/auth-context';
import { supabase } from '@/features/auth/supabase';
import {
  buildBusParticipantStates,
  shouldRetryBusStatusAfterSessionRefresh,
  type BusParticipantState,
} from '@/features/bus-management/bus-management-state';
import {
  getOriginalErrorMessage,
  getSupabaseReadFailureKind,
  type SupabaseReadFailureKind,
  withSupabaseReadTimeout,
} from '@/features/network/supabase-read';

type SyncState = 'error' | 'loading' | 'ready' | 'refreshing';

type BusManagementContextValue = {
  activeTrip: Trip | null;
  buses: TripBus[];
  hasSyncError: boolean;
  home: {
    hasBusAssignment: boolean;
    isBusSelectionAvailable: boolean;
  };
  isLoading: boolean;
  isRefreshing: boolean;
  participants: BusParticipantState[];
  refresh: (afterChange?: boolean) => Promise<void>;
  roster: AdminTripBusMember[];
  selectBus: (busId: number) => Promise<void>;
  setBusPresence: (busId: number, isOnBus: boolean) => Promise<void>;
  syncErrorMessage: string | null;
  syncErrorKind: SupabaseReadFailureKind | null;
  trips: Trip[];
};

let nextChannelId = 0;
const BusManagementContext = createContext<BusManagementContextValue | null>(null);

type BusManagementSnapshot = {
  activeTrip: Trip | null;
  buses: TripBus[];
  participants: TripParticipant[];
  roster: AdminTripBusMember[];
  trips: Trip[];
};

type ScopedSnapshot = {
  accountScope: string;
  scopeKey: string;
  data: BusManagementSnapshot;
};

const emptySnapshot: BusManagementSnapshot = {
  activeTrip: null,
  buses: [],
  participants: [],
  roster: [],
  trips: [],
};

export function BusManagementProvider({ children, view = 'home' }: PropsWithChildren<{
  view?: 'home' | 'selection' | 'admin';
}>) {
  const { isLoading: isAuthLoading, profile, session } = useAuth();
  const userId = session?.user.id ?? null;
  const isAdmin = profile?.role === 'admin';
  const fullRoster = isAdmin && view === 'admin';
  const showBuses = view === 'selection' || fullRoster;
  const profileId = profile?.id;
  const accountScope = userId ? `${userId}:${profileId}:${isAdmin}` : null;
  const scopeKey = accountScope ? `${accountScope}:${view}` : null;
  const currentAccountScopeRef = useRef(accountScope);
  const currentScopeRef = useRef(scopeKey);
  const syncedScopeRef = useRef<string | null>(null);
  const [snapshot, setSnapshot] = useState<ScopedSnapshot | null>(null);
  const [syncedScope, setSyncedScope] = useState<string | null>(null);
  const [syncState, setSyncState] = useState<SyncState>('loading');
  const [syncErrorMessage, setSyncErrorMessage] = useState<string | null>(null);
  const [syncErrorKind, setSyncErrorKind] = useState<SupabaseReadFailureKind | null>(null);
  const stateVersion = useRef(0);

  useEffect(() => {
    if (currentScopeRef.current === scopeKey) return;
    currentScopeRef.current = scopeKey;

    if (currentAccountScopeRef.current !== accountScope) {
      currentAccountScopeRef.current = accountScope;
      setSnapshot(null);
    }

    stateVersion.current += 1;
    syncedScopeRef.current = null;
    setSyncedScope(null);
    setSyncErrorMessage(null);
    setSyncErrorKind(null);
    setSyncState(userId ? 'loading' : 'ready');
  }, [accountScope, scopeKey, userId]);

  const load = useCallback(async () => {
    if (currentScopeRef.current !== scopeKey) return;
    const requestVersion = ++stateVersion.current;

    if (!accountScope || !scopeKey) {
      setSnapshot(null);
      syncedScopeRef.current = null;
      setSyncedScope(null);
      setSyncErrorMessage(null);
      setSyncErrorKind(null);
      setSyncState('ready');
      return;
    }

    setSyncState((current) =>
      syncedScopeRef.current === scopeKey && current !== 'loading' ? 'refreshing' : 'loading',
    );

    try {
      const { data: trips, error: tripError } = await withSupabaseReadTimeout((signal) => {
        const query = supabase.from('trips')
          .select('id, name, created_by_profile_id, created_at, archived_at, bus_setup_deleted_at, bus_selection_started_at')
          .order('created_at', { ascending: false });
        return (fullRoster ? query : query.is('archived_at', null)).abortSignal(signal);
      });

      if (tripError) {
        throw tripError;
      }

      const visibleTrips = trips ?? [];
      const activeTrip = visibleTrips.find((trip) => trip.archived_at === null) ?? null;

      if (!activeTrip) {
        if (requestVersion === stateVersion.current) {
          setSnapshot({ accountScope, scopeKey, data: { ...emptySnapshot, trips: visibleTrips } });
          syncedScopeRef.current = scopeKey;
          setSyncedScope(scopeKey);
          setSyncErrorMessage(null);
          setSyncErrorKind(null);
          setSyncState('ready');
        }
        return;
      }

      const [busesResult, participantsResult, rosterResult] = await Promise.all([
        showBuses ? withSupabaseReadTimeout((signal) =>
          supabase
            .from('trip_buses')
            .select('id, trip_id, name, sort_order, leader_participant_id, created_at')
            .eq('trip_id', activeTrip.id)
            .order('sort_order')
            .abortSignal(signal),
        ) : Promise.resolve({ data: [], error: null }),
        fullRoster || profileId ? withSupabaseReadTimeout((signal) => {
          const query = supabase.from('trip_participants')
            .select(
              'id, trip_id, bus_id, profile_id, assignment_family_id, participant_code, display_name, is_on_bus, created_at, updated_at',
            )
            .eq('trip_id', activeTrip.id)
            .order('display_name');
          return (fullRoster ? query : query.eq('profile_id', profileId!)).abortSignal(signal);
        }) : Promise.resolve({ data: [], error: null }),
        fullRoster
          ? withSupabaseReadTimeout((signal) =>
              supabase.rpc('admin_trip_bus_roster', { p_trip_id: activeTrip.id }).abortSignal(signal),
            )
          : Promise.resolve({ data: [] as AdminTripBusMember[], error: null }),
      ]);

      if (busesResult.error) throw busesResult.error;
      if (participantsResult.error) throw participantsResult.error;
      if (rosterResult.error) throw rosterResult.error;
      if (requestVersion === stateVersion.current) {
        setSnapshot({
          accountScope,
          scopeKey,
          data: {
            activeTrip,
            buses: busesResult.data ?? [],
            participants: participantsResult.data ?? [],
            roster: rosterResult.data ?? [],
            trips: visibleTrips,
          },
        });
        syncedScopeRef.current = scopeKey;
        setSyncedScope(scopeKey);
        setSyncErrorMessage(null);
        setSyncErrorKind(null);
        setSyncState('ready');
      }
    } catch (error) {
      if (requestVersion === stateVersion.current) {
        syncedScopeRef.current = scopeKey;
        setSyncedScope(scopeKey);
        setSyncErrorMessage(getOriginalErrorMessage(error));
        setSyncErrorKind(getSupabaseReadFailureKind(error));
        setSyncState('error');
      }
    }
  }, [accountScope, fullRoster, profileId, scopeKey, showBuses]);
  const reads = useCoalescedRead(load);
  const { refresh } = reads;
  const visibleSnapshot = syncedScope === scopeKey && snapshot?.scopeKey === scopeKey
    ? snapshot.data : emptySnapshot;
  // Home uses the last server-confirmed trip across view changes for this account.
  const homeSnapshot = snapshot?.accountScope === accountScope ? snapshot.data : emptySnapshot;

  const mutateOwnAssignment = useCallback(async (busId: number, isOnBus?: boolean) => {
    const tripId = visibleSnapshot.activeTrip?.id;
    if (!userId || !tripId || currentScopeRef.current !== scopeKey) {
      throw new Error('Active trip not found.');
    }
    const action = () => isOnBus === undefined
      ? supabase.rpc('select_trip_bus', { p_trip_id: tripId, p_bus_id: busId })
      : supabase.rpc('set_trip_bus_presence', { p_trip_id: tripId, p_bus_id: busId, p_is_on_bus: isOnBus });
    let result = await action();
    if (currentScopeRef.current !== scopeKey) return;
    if (result.error && shouldRetryBusStatusAfterSessionRefresh(result.error)) {
      const renewed = await supabase.auth.refreshSession();
      if (currentScopeRef.current !== scopeKey) return;
      if (!renewed.error && renewed.data.session?.user.id === userId) result = await action();
    }
    if (currentScopeRef.current !== scopeKey) return;
    if (result.error) {
      await refresh(true);
      throw result.error;
    }
    // Invalidate reads begun before this write, and keep the confirmed choice
    // visible even when the following background refresh fails.
    stateVersion.current += 1;
    const saved = result.data;
    if (saved) setSnapshot((current) => {
      if (current?.scopeKey !== scopeKey || current.data.activeTrip?.id !== tripId) return current;
      const { buses, participants, roster } = current.data;
      return {
        ...current,
        data: {
          ...current.data,
          buses: buses.map((bus) =>
            bus.id !== saved.bus_id && bus.leader_participant_id === saved.id
              ? { ...bus, leader_participant_id: null } : bus),
          participants: [...participants.filter((person) => person.profile_id !== saved.profile_id), saved],
          roster: roster.map((person) => person.user_id === userId
            ? { ...person, bus_id: saved.bus_id, participant_id: saved.id, is_on_bus: saved.is_on_bus } : person),
        },
      };
    });
    await refresh(true);
  }, [refresh, scopeKey, userId, visibleSnapshot.activeTrip?.id]);

  const selectBus = useCallback((busId: number) => mutateOwnAssignment(busId), [mutateOwnAssignment]);
  const setBusPresence = useCallback((busId: number, isOnBus: boolean) =>
    mutateOwnAssignment(busId, isOnBus), [mutateOwnAssignment]);

  useEffect(() => {
    if (isAuthLoading || !userId) return;
    const channel = supabase.channel(`bus-management-state:${userId}:${++nextChannelId}`);
    const stop = watchTravelSnapshot(channel, [
      'trips', fullRoster ? 'trip_participants' : { table: 'trip_participants', filter: `profile_id=eq.${profileId ?? 0}` },
      ...(showBuses ? ['trip_buses'] : []), ...(fullRoster ? ['profiles'] : []),
    ], refresh);
    return () => {
      stop();
      stateVersion.current += 1;
      reads.reset();
      void supabase.removeChannel(channel);
    };
  }, [fullRoster, isAuthLoading, profileId, reads, refresh, showBuses, userId]);

  const participants = useMemo(
    () =>
      buildBusParticipantStates(
        visibleSnapshot.participants,
        visibleSnapshot.buses,
        [],
      ),
    [visibleSnapshot.buses, visibleSnapshot.participants],
  );
  const value = useMemo<BusManagementContextValue>(
    () => ({
      activeTrip: visibleSnapshot.activeTrip,
      buses: visibleSnapshot.buses,
      hasSyncError: syncState === 'error',
      home: {
        hasBusAssignment: homeSnapshot.participants.some((participant) => participant.profile_id === profileId),
        isBusSelectionAvailable: Boolean(homeSnapshot.activeTrip?.bus_selection_started_at),
      },
      isLoading: !!userId && (syncState === 'loading' || syncedScope !== scopeKey),
      isRefreshing: syncState === 'refreshing',
      participants,
      refresh,
      roster: visibleSnapshot.roster,
      selectBus,
      setBusPresence,
      syncErrorMessage,
      syncErrorKind,
      trips: visibleSnapshot.trips,
    }),
    [homeSnapshot, participants, profileId, refresh, scopeKey, selectBus, setBusPresence, syncErrorKind, syncErrorMessage, syncState, syncedScope, userId, visibleSnapshot],
  );

  return <BusManagementContext.Provider value={value}>{children}</BusManagementContext.Provider>;
}

export function useBusManagement() {
  const value = useContext(BusManagementContext);

  if (!value) {
    throw new Error('useBusManagement must be used inside BusManagementProvider.');
  }

  return value;
}
