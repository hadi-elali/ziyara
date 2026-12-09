import { AppState, Platform } from 'react-native';
import type { RealtimeChannel } from '@supabase/supabase-js';

// Bus and group snapshots use the same foreground, reconnect and fallback lifecycle.
export function watchTravelSnapshot(
  channel: RealtimeChannel,
  tables: (string | { table: string; filter: string })[],
  refresh: (afterChange?: boolean) => Promise<void>,
) {
  let active = AppState.currentState !== 'background' && AppState.currentState !== 'inactive';
  let connected = false;
  let stopped = false;
  let timer: ReturnType<typeof setTimeout>;
  let pending: ReturnType<typeof setTimeout>;
  const visible = () => Platform.OS === 'web' && typeof document !== 'undefined'
    ? document.visibilityState !== 'hidden' : active;

  function invalidate() {
    if (stopped) return;
    clearTimeout(pending);
    pending = setTimeout(() => {
      if (!stopped && visible()) void refresh(true);
    }, 75);
  }

  channel.on('system', {}, (message) => {
    if (message.extension === 'postgres_changes' && message.status === 'ok') invalidate();
  });
  for (const table of tables) {
    if (typeof table === 'string') {
      channel.on('postgres_changes', { event: '*', schema: 'public', table }, invalidate);
    } else {
      channel.on('postgres_changes', { event: 'INSERT', schema: 'public', ...table }, invalidate);
      channel.on('postgres_changes', { event: 'UPDATE', schema: 'public', ...table }, invalidate);
      // Under RLS a DELETE may carry only the primary key.
      channel.on('postgres_changes', { event: 'DELETE', schema: 'public', table: table.table }, invalidate);
    }
  }

  function scheduleFallback() {
    clearTimeout(timer);
    if (stopped) return;
    timer = setTimeout(() => {
      if (visible()) void refresh();
      scheduleFallback();
    }, (connected ? 15 * 60_000 : 60_000) + Math.random() * 30_000);
  }

  channel.subscribe((status) => {
    connected = status === 'SUBSCRIBED';
    if (connected) invalidate();
    scheduleFallback();
  });
  invalidate();
  scheduleFallback();
  const app = AppState.addEventListener('change', (state) => {
    active = state === 'active';
    if (active) invalidate();
  });
  if (Platform.OS === 'web' && typeof window !== 'undefined') {
    window.addEventListener('online', invalidate);
    window.addEventListener('focus', invalidate);
    document.addEventListener('visibilitychange', invalidate);
  }
  return () => {
    stopped = true;
    clearTimeout(timer);
    clearTimeout(pending);
    app.remove();
    if (Platform.OS === 'web' && typeof window !== 'undefined') {
      window.removeEventListener('online', invalidate);
      window.removeEventListener('focus', invalidate);
      document.removeEventListener('visibilitychange', invalidate);
    }
  };
}
