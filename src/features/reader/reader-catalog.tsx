import { createContext, useCallback, useContext, useEffect, useRef, useState, type PropsWithChildren } from 'react';

import { getOriginalErrorMessage, getSupabaseReadFailureKind, type SupabaseReadFailureKind } from '@/features/network/supabase-read';
import { loadLocalReaderSnapshot, type ReaderSnapshot } from './published-reader-snapshot';
import { syncReaderCatalog } from './reader-catalog-sync';

type ReaderCatalog = {
  contents: ReaderSnapshot['contents'];
  error: string | null;
  errorKind: SupabaseReadFailureKind | null;
  isLoading: boolean;
  refresh: () => Promise<void>;
  refreshAfterPublication: () => Promise<void>;
};

const ReaderCatalogContext = createContext<ReaderCatalog | null>(null);
const emptySnapshot: ReaderSnapshot = { contents: [], version: null };

export function ReaderCatalogProvider({ children }: PropsWithChildren) {
  const [snapshot, setSnapshot] = useState(emptySnapshot);
  const local = useRef<ReaderSnapshot | undefined>(undefined);
  const pending = useRef<Promise<void> | null>(null);
  const [loading, setLoading] = useState(true);
  const [failure, setFailure] = useState<ReaderCatalog['errorKind']>(null);
  const [error, setError] = useState<string | null>(null);

  const refresh = useCallback(() => {
    if (pending.current) return pending.current;
    setLoading(true);
    setFailure(null);
    setError(null);
    pending.current = (async () => {
      try {
        if (!local.current) {
          local.current = await loadLocalReaderSnapshot().catch(() => undefined);
          if (local.current) setSnapshot(local.current);
        }
        local.current = await syncReaderCatalog(local.current);
        setSnapshot(local.current);
      } catch (cause) {
        setFailure(getSupabaseReadFailureKind(cause));
        setError(getOriginalErrorMessage(cause) ?? 'Die Lesetexte konnten nicht aktualisiert werden.');
      } finally {
        setLoading(false);
        pending.current = null;
      }
    })();
    return pending.current;
  }, []);

  const refreshAfterPublication = useCallback(async () => {
    // An in-flight version check may have started before the editor committed its changes.
    if (pending.current) await pending.current;
    await refresh();
  }, [refresh]);

  useEffect(() => { void refresh(); }, [refresh]);

  return <ReaderCatalogContext.Provider value={{
    contents: snapshot.contents, error, errorKind: failure, refresh, refreshAfterPublication,
    isLoading: loading && snapshot.version === null && !snapshot.contents.length,
  }}>{children}</ReaderCatalogContext.Provider>;
}

export function useReaderCatalog() {
  const catalog = useContext(ReaderCatalogContext);
  if (!catalog) throw new Error('ReaderCatalogProvider fehlt.');
  return catalog;
}
