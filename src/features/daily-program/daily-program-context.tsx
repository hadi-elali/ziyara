import {
  createContext, type PropsWithChildren, useCallback, useContext, useEffect, useRef, useState,
} from 'react';
import { AppState, Platform } from 'react-native';

import type { DailyProgram } from '@/domain/database';
import { useAuth } from '@/features/auth/auth-context';
import { supabase } from '@/features/auth/supabase';
import { useDailyProgramCache } from '@/features/daily-program/daily-program-cache';
import { localISODate } from '@/features/daily-program/daily-program-state';
import { useCoalescedRead } from '@/features/network/coalesced-read';
import {
  getOriginalErrorMessage, getSupabaseReadFailureKind, type SupabaseReadFailureKind, withSupabaseReadTimeout,
} from '@/features/network/supabase-read';

type DailyProgramContextValue = {
  hasProgramSnapshot: boolean;
  hasHistorySnapshot: boolean;
  hasSyncError: boolean;
  isLoading: boolean;
  isRefreshing: boolean;
  programs: DailyProgram[];
  refresh: (afterChange?: boolean) => Promise<void>;
  syncErrorMessage: string | null;
  syncErrorKind: SupabaseReadFailureKind | null;
};

const DailyProgramContext = createContext<DailyProgramContextValue | null>(null);
let nextChannelId = 0;
// Realtime has no replay guarantee while a join still looks healthy.
const maxAgeMs = 10 * 60_000;

export function DailyProgramProvider({ children, history = false }: PropsWithChildren<{ history?: boolean }>) {
  const { isAdmin, isLoading: isAuthLoading, session } = useAuth();
  const userId = session?.user.id;
  const includeHistory = Boolean(history && isAdmin);
  const scope = userId ? `${userId}:${includeHistory}` : null;
  const [cache, saveCache] = useDailyProgramCache();
  const version = useRef(0);
  const activeScope = useRef(scope);
  const lastSuccess = useRef(0);
  const [sync, setSync] = useState<{
    scope: string | null;
    busy: boolean;
    error: { kind: SupabaseReadFailureKind; message: string | null } | null;
  }>({ scope: null, busy: false, error: null });

  const load = useCallback(async () => {
    if (!userId || activeScope.current !== scope) return;
    const generation = version.current;
    setSync({ scope, busy: true, error: null });
    try {
      const { data, error } = await withSupabaseReadTimeout((signal) => {
        const table = supabase.from('daily_programs');
        const projection = 'id, program_date, title, items:daily_program_items(id, program_id, position, details, push_scheduled_at, push_started_at)';
        // The editor needs the original whitespace and can open past dates.
        const query = includeHistory
          ? table.select(`details, ${projection}`)
          : table.select(projection).gte('program_date', localISODate());
        return query.order('program_date').abortSignal(signal);
      });
      if (error) throw error;
      if (generation !== version.current) return;
      const programs = (data ?? []).map((row) => ({
        ...row,
        details: 'details' in row && typeof row.details === 'string' ? row.details :
          [...row.items].sort((a, b) => a.position - b.position).map((item) => item.details).join('\n'),
      }));
      lastSuccess.current = Date.now();
      saveCache({ programs, userId, includesHistory: includeHistory });
      setSync({ scope, busy: false, error: null });
    } catch (error) {
      if (generation !== version.current) return;
      lastSuccess.current = 0;
      setSync({ scope, busy: false, error: {
        kind: getSupabaseReadFailureKind(error), message: getOriginalErrorMessage(error),
      } });
    }
  }, [includeHistory, saveCache, scope, userId]);
  const reads = useCoalescedRead(load);

  useEffect(() => {
    activeScope.current = scope;
    if (isAuthLoading || !userId) return;
    let active = AppState.currentState !== 'background' && AppState.currentState !== 'inactive';
    let dirty = true;
    let connected = false;
    let stopped = false;
    let date = localISODate();
    let pending: ReturnType<typeof setTimeout>;
    let timer: ReturnType<typeof setTimeout>;
    const visible = () => Platform.OS === 'web' && typeof document !== 'undefined'
      ? document.visibilityState !== 'hidden' : active;

    function reconcile() {
      if (!visible() || stopped) return;
      const today = localISODate();
      if (dirty || date !== today || Date.now() - lastSuccess.current >= maxAgeMs) {
        const changed = dirty || date !== today;
        dirty = false;
        date = today;
        void reads.refresh(changed);
      }
    }

    function invalidate() {
      if (stopped) return;
      dirty = true;
      clearTimeout(pending);
      pending = setTimeout(reconcile, 100);
    }

    const channel = supabase.channel(`daily-program-state:${userId}:${++nextChannelId}`);
    channel.on('system', {}, (message) => {
      // The WebSocket can join before the Postgres subscription catches up.
      if (message.extension === 'postgres_changes' && message.status === 'ok') invalidate();
    });
    // Publishing, scheduling and claiming all update the parent. Subscribing to
    // both tables fans out each agenda edit to every connected device twice or more.
    channel.on('postgres_changes', { event: '*', schema: 'public', table: 'daily_programs' }, invalidate);
    channel.subscribe((status) => {
      connected = status === 'SUBSCRIBED';
      if (connected) invalidate(); // Cover edits missed before joining or while disconnected.
    });
    invalidate();

    function scheduleCheck() {
      const now = new Date();
      const midnight = new Date(now);
      midnight.setHours(24, 0, 0, 0);
      // Check freshness and the local date without reading on every timer tick.
      timer = setTimeout(() => {
        if (!connected) dirty = true;
        reconcile();
        scheduleCheck();
      }, Math.min(midnight.getTime() - now.getTime(), 60_000 + Math.random() * 30_000));
    }
    scheduleCheck();
    const app = AppState.addEventListener('change', (state) => {
      active = state === 'active';
      if (active) reconcile();
    });
    if (Platform.OS === 'web' && typeof window !== 'undefined') {
      window.addEventListener('online', invalidate);
      document.addEventListener('visibilitychange', reconcile);
    }
    return () => {
      activeScope.current = null;
      stopped = true;
      clearTimeout(pending);
      clearTimeout(timer);
      app.remove();
      if (Platform.OS === 'web' && typeof window !== 'undefined') {
        window.removeEventListener('online', invalidate);
        document.removeEventListener('visibilitychange', reconcile);
      }
      version.current += 1;
      reads.reset();
      void supabase.removeChannel(channel);
    };
  }, [isAuthLoading, reads, scope, userId]);

  const snapshot = userId && cache?.userId === userId
    ? cache : null;
  const current = sync.scope === scope ? sync : null;
  const value: DailyProgramContextValue = {
    hasProgramSnapshot: Boolean(snapshot),
    hasHistorySnapshot: Boolean(snapshot && snapshot.includesHistory !== false),
    hasSyncError: Boolean(current?.error),
    isLoading: Boolean(userId && !snapshot && !current?.error),
    isRefreshing: Boolean(snapshot && (!current || current.busy)),
    programs: snapshot?.programs ?? [],
    refresh: reads.refresh,
    syncErrorKind: current?.error?.kind ?? null,
    syncErrorMessage: current?.error?.message ?? null,
  };
  return <DailyProgramContext.Provider value={value}>{children}</DailyProgramContext.Provider>;
}

export function useDailyProgram() {
  const value = useContext(DailyProgramContext);
  if (!value) throw new Error('useDailyProgram must be used inside DailyProgramProvider.');
  return value;
}
