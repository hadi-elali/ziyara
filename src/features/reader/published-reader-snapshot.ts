import AsyncStorage from '@react-native-async-storage/async-storage';

import type { ReligiousContent } from '@/domain/types';
import { readSnapshot, writeSnapshot } from './reader-snapshot-storage';

export const legacyReaderKey = 'ziyara.published-reader.v1';
const readerSnapshotFormatVersion = 2;

export type ReaderSnapshot = {
  version: number | null;
  contents: ReligiousContent[];
  formatVersion?: number;
};

export function parsePublishedReaderCache(value: unknown): ReligiousContent[] | undefined {
  if (!Array.isArray(value)) return undefined;
  return value.every((item: Partial<ReligiousContent> | null) => item && item.isRemote === true
    && ((item.verificationStatus === 'verified' && (item.contentPolicy === undefined || item.contentPolicy === 'approved_for_offline'))
      || (item.isImported === true && item.verificationStatus === 'needs_review' && item.contentPolicy === 'pending_rights_review'))
    && typeof item.slug === 'string'
    && typeof item.id === 'string' && typeof item.title === 'string' && typeof item.notes === 'string'
    && typeof item.language === 'string' && ['dua', 'ziyarah', 'salawat', 'surah', 'instruction'].includes(item.type ?? '')
    && (item.sources === undefined || (Array.isArray(item.sources) && item.sources.every((source) => source
      && typeof source.id === 'string' && typeof source.title === 'string' && typeof source.notes === 'string'
      && (source.url === undefined || typeof source.url === 'string'))))
    && Array.isArray(item.sourceReferences) && item.sourceReferences.every((id) => typeof id === 'string')
    && Array.isArray(item.placeIds) && item.placeIds.every((id) => typeof id === 'string')
    && Array.isArray(item.paragraphs) && item.paragraphs.every((p) => p && typeof p.arabic === 'string'
      && typeof p.transliteration === 'string' && typeof p.translation_de === 'string'
      && (p.kind === undefined || ['text', 'introduction', 'heading', 'note'].includes(p.kind))
      && (p.translation_en === undefined || typeof p.translation_en === 'string')))
    ? value as ReligiousContent[] : undefined;
}

export function parseReaderSnapshot(value: unknown): ReaderSnapshot | undefined {
  if (!value || typeof value !== 'object' || !('version' in value) || !('contents' in value)) return undefined;
  const { version } = value;
  if (typeof version !== 'number' || !Number.isSafeInteger(version) || version < 1) return undefined;
  const contents = parsePublishedReaderCache(value.contents);
  // Keep old snapshots readable offline and refresh them online to load additional sources.
  const isCurrentFormat = 'formatVersion' in value && value.formatVersion === readerSnapshotFormatVersion;
  return contents && { version: isCurrentFormat ? version : null, contents };
}

export async function loadLocalReaderSnapshot(): Promise<ReaderSnapshot | undefined> {
  const stored = await readSnapshot().catch(() => undefined);
  const snapshot = parseReaderSnapshot(stored);
  if (snapshot) return snapshot;

  // Early releases only stored metadata and previously opened bodies. Never assign them a version.
  const raw = await AsyncStorage.getItem(legacyReaderKey);
  if (!raw) return undefined;
  try {
    const legacy = JSON.parse(raw);
    const contents = parsePublishedReaderCache(Array.isArray(legacy) ? legacy : legacy?.contents);
    return contents && { contents, version: null };
  } catch {
    return undefined;
  }
}

export async function saveLocalReaderSnapshot(snapshot: ReaderSnapshot) {
  if (!parseReaderSnapshot(snapshot)) throw new Error('Die geladenen Lesetexte sind unvollständig.');
  await writeSnapshot({ ...snapshot, formatVersion: readerSnapshotFormatVersion });
  await AsyncStorage.removeItem(legacyReaderKey).catch(() => undefined);
}
