import { useCallback, useMemo, useRef } from 'react';

type Read = {
  promise: Promise<void>;
  changed: boolean;
  started: boolean;
};

/** Share a snapshot read and repeat it if a change arrived after the read started. */
export function useCoalescedRead(load: () => Promise<void>) {
  const running = useRef(new Map<typeof load, Read>());
  const refresh = useCallback((afterChange = false) => {
    const reads = running.current;
    const current = reads.get(load);
    if (current) {
      if (afterChange && current.started) current.changed = true;
      return current.promise;
    }
    const read: Read = {
      changed: false,
      started: false,
      promise: Promise.resolve().then(async () => {
        try {
          while (reads.get(load) === read) {
            read.started = true;
            read.changed = false;
            await load();
            if (!read.changed) break;
          }
        } finally {
          if (reads.get(load) === read) reads.delete(load);
        }
      }),
    };
    reads.set(load, read);
    return read.promise;
  }, [load]);
  const reset = useCallback(() => {
    running.current.delete(load);
  }, [load]);
  return useMemo(() => ({ refresh, reset }), [refresh, reset]);
}
