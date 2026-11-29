import type { ReligiousContent } from '@/domain/types';
import { supabase } from '@/features/auth/supabase';
import { withSupabaseReadTimeout } from '@/features/network/supabase-read';
import { type ReaderSnapshot, saveLocalReaderSnapshot } from './published-reader-snapshot';
import { mapReligiousContentDocument, mapReligiousContentMetadata } from './religious-content-mapping';

async function readVersion() {
  const { data, error } = await withSupabaseReadTimeout((signal) => supabase
    .from('reader_catalog_version').select('version').eq('id', 1).abortSignal(signal).single());
  if (error) throw error;
  if (!Number.isSafeInteger(data.version) || data.version < 1) throw new Error('Ungültige Lesetext-Version.');
  return data.version;
}

async function readDocuments() {
  const contents: ReligiousContent[] = [];
  let lastId: string | undefined;
  for (;;) {
    const { data, error } = await withSupabaseReadTimeout((signal) => {
      const query = supabase.from('published_reader_documents').select('*').order('id').limit(12);
      return (lastId === undefined ? query : query.gt('id', lastId)).abortSignal(signal);
    }, 60_000);
    if (error) throw error;
    if (!data.length) return contents;
    for (const row of data) {
      // A published metadata-only entry can still fall back to a bundled text in the reader.
      const item = mapReligiousContentDocument(row) ?? mapReligiousContentMetadata(row);
      if (!item) throw new Error('Ein veröffentlichter Lesetext konnte nicht geladen werden.');
      contents.push(item);
    }
    lastId = data[data.length - 1].id;
  }
}

export async function syncReaderCatalog(local?: ReaderSnapshot): Promise<ReaderSnapshot> {
  let version = await readVersion();
  if (local?.version === version) return local;
  for (let attempt = 0; attempt < 2; attempt++) {
    const contents = await readDocuments();
    const current = await readVersion();
    if (current === version) {
      const snapshot = { contents, version };
      await saveLocalReaderSnapshot(snapshot);
      return snapshot;
    }
    version = current;
  }
  throw new Error('Die Lesetexte wurden während des Ladens geändert. Bitte erneut versuchen.');
}
