import { supabase } from '@/features/auth/supabase';
import { useRealtimeBooleanSetting } from '@/features/network/use-realtime-boolean-setting';

function readRegistrationAvailability(signal: AbortSignal) {
  return supabase.rpc('get_registration_enabled').abortSignal(signal);
}

export function useRegistrationAvailability() {
  const { value: enabled, hasError, refresh } = useRealtimeBooleanSetting(
    'registration_settings',
    readRegistrationAvailability,
  );
  return { enabled, hasError, refresh };
}
