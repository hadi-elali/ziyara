import { allowScreenCaptureAsync, preventScreenCaptureAsync } from 'expo-screen-capture';
import { useEffect, useRef, useState } from 'react';

export function useScreenCaptureProtection(allowed: boolean) {
  const [status, setStatus] = useState<'pending' | 'applied' | 'error'>('pending');
  const pending = useRef(Promise.resolve());

  useEffect(() => {
    let active = true;

    // Apply native changes in order even when the server value changes
    // while a previous native call is still running.
    pending.current = pending.current.then(async () => {
      if (!active) return;
      try {
        if (allowed) await allowScreenCaptureAsync('ziyara-app');
        else await preventScreenCaptureAsync('ziyara-app');
        if (active) setStatus('applied');
      } catch {
        if (active) setStatus('error');
      }
    });

    return () => { active = false; };
  }, [allowed]);

  return { ready: status !== 'pending', deviceError: status === 'error' };
}
