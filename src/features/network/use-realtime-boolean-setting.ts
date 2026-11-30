import { useCallback, useEffect, useId, useRef, useState } from 'react';
import { AppState, Platform } from 'react-native';

import type { Database } from '@/domain/database';
import { supabase } from '@/features/auth/supabase';
import { withSupabaseReadTimeout } from '@/features/network/supabase-read';

type SettingRead = (signal: AbortSignal) => PromiseLike<{ data: boolean | null; error: unknown }>;

export function useRealtimeBooleanSetting(table: keyof Database['public']['Tables'], read: SettingRead) {
  const [value, setValue] = useState<boolean | null>(null);
  const [hasError, setHasError] = useState(false);
  const sequence = useRef(0);
  const mounted = useRef(false);
  const channelId = useId();

  const refresh = useCallback(async (): Promise<boolean | null> => {
    const request = ++sequence.current;
    try {
      const { data, error } = await withSupabaseReadTimeout(read);
      if (error) throw error;
      if (typeof data !== 'boolean') throw new Error(`Invalid boolean setting in ${table}.`);
      if (mounted.current && request === sequence.current) {
        setValue(data);
        setHasError(false);
      }
      return data;
    } catch {
      if (mounted.current && request === sequence.current) {
        setValue(null);
        setHasError(true);
      }
      return null;
    }
  }, [read, table]);

  useEffect(() => {
    mounted.current = true;
    let active = true;
    const onChange = () => { if (active) void refresh(); };
    const isVisible = () => Platform.OS === 'web'
      ? typeof document !== 'undefined' && document.visibilityState === 'visible'
      : AppState.currentState === 'active';
    void Promise.resolve().then(onChange);

    const channel = supabase
      .channel(`${table}:${channelId}`)
      .on('postgres_changes', { event: '*', schema: 'public', table }, onChange)
      .subscribe((status) => {
        // Reconcile changes missed while joining or reconnecting.
        if (status === 'SUBSCRIBED') onChange();
      });
    const poll = setInterval(() => {
      if (isVisible()) onChange();
    }, 30_000);
    const onVisible = () => { if (isVisible()) onChange(); };
    const subscription = AppState.addEventListener('change', (state) => {
      if (state === 'active') onChange();
    });
    if (Platform.OS === 'web') {
      window.addEventListener('focus', onChange);
      document.addEventListener('visibilitychange', onVisible);
    }

    return () => {
      active = false;
      mounted.current = false;
      sequence.current += 1;
      clearInterval(poll);
      subscription.remove();
      void supabase.removeChannel(channel);
      if (Platform.OS === 'web') {
        window.removeEventListener('focus', onChange);
        document.removeEventListener('visibilitychange', onVisible);
      }
    };
  }, [channelId, refresh, table]);

  return { value, hasError, refresh };
}
