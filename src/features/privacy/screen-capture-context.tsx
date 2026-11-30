import { createContext, type PropsWithChildren, useContext } from 'react';

import { supabase } from '@/features/auth/supabase';
import { useRealtimeBooleanSetting } from '@/features/network/use-realtime-boolean-setting';

import { useScreenCaptureProtection } from './use-screen-capture-protection';

async function readScreenCaptureSetting(signal: AbortSignal) {
  const { data, error } = await supabase
    .from('screen_capture_settings')
    .select('allowed')
    .eq('id', 1)
    .abortSignal(signal)
    .single();
  return { data: data?.allowed ?? null, error };
}

type ScreenCaptureSettings = ReturnType<typeof useRealtimeBooleanSetting> & ReturnType<typeof useScreenCaptureProtection>;
const ScreenCaptureContext = createContext<ScreenCaptureSettings | null>(null);

export function ScreenCaptureProvider({ children }: PropsWithChildren) {
  const { value, hasError, refresh } = useRealtimeBooleanSetting('screen_capture_settings', readScreenCaptureSetting);
  const { ready, deviceError } = useScreenCaptureProtection(value === true);
  return (
    <ScreenCaptureContext.Provider value={{ value, hasError, refresh, ready, deviceError }}>
      {children}
    </ScreenCaptureContext.Provider>
  );
}

export function useScreenCaptureSettings() {
  return useContext(ScreenCaptureContext);
}
