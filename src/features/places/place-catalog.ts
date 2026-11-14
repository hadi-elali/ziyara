import { useFocusEffect } from 'expo-router';
import { useCallback, useMemo, useRef, useState } from 'react';

import { allPlaces } from '@/data/places';
import type { ShrinePlaceRecord } from '@/domain/database';
import { supabase } from '@/features/auth/supabase';
import { getOriginalErrorMessage, withSupabaseReadTimeout } from '@/features/network/supabase-read';
import { createPersistentState } from '@/features/storage/persistentState';
import { isShrinePlaceRecord, mapShrinePlace, parseCoordinate, parseShrineCache, shrineDraftError, type ShrineDraft } from './shrine-data';

const useShrineCache = createPersistentState<ShrinePlaceRecord[]>('ziyara.shrine-places.v1', [], parseShrineCache);
let mutationRevision = 0;

export async function createShrine(draft: ShrineDraft) {
  const validationError = shrineDraftError(draft);
  if (validationError) throw new Error(validationError);
  const { data, error } = await supabase.rpc('admin_create_shrine', { p_entry: {
    id: draft.id, name: draft.name.trim(), city: draft.city.trim(), province: draft.province.trim(),
    description: draft.description.trim(), latitude: parseCoordinate(draft.latitude)!,
    longitude: parseCoordinate(draft.longitude)!, source_url: draft.sourceUrl.trim(), image_url: draft.imageUrl.trim(),
  } });
  if (error) throw error;
  if (!isShrinePlaceRecord(data)) throw new Error('shrines.invalidResponse');
  return data;
}

export function usePlaceCatalog() {
  const [rows, setRows, cacheLoaded] = useShrineCache();
  const [error, setError] = useState<string | null>(null);
  const [fetching, setFetching] = useState(true);
  const sequence = useRef(0);
  const refresh = useCallback(async () => {
    const request = ++sequence.current;
    const revision = mutationRevision;
    setFetching(true);
    setError(null);
    try {
      const next: ShrinePlaceRecord[] = [];
      for (let from = 0; ; from += 200) {
        const { data, error: readError } = await withSupabaseReadTimeout((signal) => supabase
          .from('shrine_places').select('*').order('id').range(from, from + 199).abortSignal(signal));
        if (readError) throw readError;
        if (!data?.every(isShrinePlaceRecord)) throw new Error('shrines.invalidResponse');
        next.push(...data);
        if (data.length < 200) break;
      }
      if (sequence.current === request && mutationRevision === revision) setRows(next);
    } catch (cause) {
      if (sequence.current === request) setError(getOriginalErrorMessage(cause) ?? 'shrines.loadError');
    } finally {
      if (sequence.current === request) setFetching(false);
    }
  }, [setRows]);
  useFocusEffect(useCallback(() => {
    void refresh();
    return () => { sequence.current += 1; };
  }, [refresh]));
  const addShrine = useCallback((row: ShrinePlaceRecord) => {
    mutationRevision += 1;
    setRows((previous) => [...previous.filter((item) => item.id !== row.id), row]);
  }, [setRows]);
  const places = useMemo(() => [...allPlaces, ...rows.map(mapShrinePlace)], [rows]);
  return { places, error, refresh, addShrine, isLoading: !cacheLoaded || (fetching && rows.length === 0) };
}
