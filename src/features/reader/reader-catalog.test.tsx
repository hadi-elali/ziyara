import { afterEach, beforeEach, expect, it, jest } from '@jest/globals';
import { useEffect } from 'react';
import AsyncStorage from '@react-native-async-storage/async-storage';
import { act, create, type ReactTestRenderer } from 'react-test-renderer';

import type { ReligiousContentRecord } from '@/domain/database';
import { ReaderCatalogProvider, useReaderCatalog } from './reader-catalog';
import { legacyReaderKey, parsePublishedReaderCache } from './published-reader-snapshot';
import { useReligiousContent } from './religious-content-source';

const mockVersion = jest.fn<() => Promise<number>>();
const mockPage = jest.fn<(after?: string) => Promise<ReligiousContentRecord[]>>();
const mockSelect = jest.fn<(columns: string) => void>();
jest.mock('@/features/auth/supabase', () => ({ supabase: { from: (table: string) => {
  if (table === 'reader_catalog_version') {
    const query = { select: (columns: string) => { mockSelect(columns); return query; },
      eq: () => query, abortSignal: () => query, single: async () => ({ data: { version: await mockVersion() } }) };
    return query;
  }
  if (table !== 'published_reader_documents') throw new Error('Unexpected reader query ' + table);
  let after: string | undefined;
  const query = { select: () => query, order: () => query, limit: () => query,
    gt: (_: string, id: string) => { after = id; return query; },
    abortSignal: async () => ({ data: await mockPage(after) }) };
  return query;
} } }));

const mockFiles = new Map<string, string>();
const mockWrite = jest.fn(async (key: string, value: string) => { mockFiles.set(key, value); });
jest.mock('expo-file-system/legacy', () => ({
  documentDirectory: 'files/',
  writeAsStringAsync: (key: string, value: string) => mockWrite(key, value),
  readAsStringAsync: async (key: string) => mockFiles.get(key),
  deleteAsync: async (key: string) => { mockFiles.delete(key); },
}));

const row: ReligiousContentRecord = {
  id: 'a', slug: 'text-a', title: 'Test A', content_type: 'dua', version: '1', language: 'Arabic',
  notes: '', source_references: ['test-source'], verification_status: 'needs_review', content_policy: 'pending_rights_review',
  reviewed_by: null, reviewed_at: null, is_published: true, is_imported: true, place_ids: ['test-place'],
  created_at: '2026-11-28', updated_at: '2026-11-28', source_title: 'Source A',
  reader_blocks: [{ arabic: '', transliteration: '', translation_de: 'Exact edited sample' }],
};
const rowB: ReligiousContentRecord = {
  ...row, id: 'b', slug: 'text-b', is_imported: false, verification_status: 'verified',
  content_policy: 'approved_for_offline', reviewed_by: 'Reviewer', reviewed_at: '2026-11-28', source_title: '',
  body: 'نص تجريبي\n*latin*\nEnglish sample', reader_blocks: null,
};
let catalog: ReturnType<typeof useReaderCatalog>;
let reader: ReturnType<typeof useReligiousContent>;
function Screen({ slug }: { slug?: string }) {
  const nextCatalog = useReaderCatalog();
  const nextReader = useReligiousContent(slug);
  useEffect(() => {
    catalog = nextCatalog;
    reader = nextReader;
  }, [nextCatalog, nextReader]);
  return null;
}
let renderer: ReactTestRenderer;
async function launch(slug?: string) {
  await act(async () => { renderer = create(<ReaderCatalogProvider><Screen slug={slug} /></ReaderCatalogProvider>); });
}
async function restart(slug?: string) {
  await act(async () => renderer.unmount());
  await launch(slug);
}

beforeEach(async () => {
  (globalThis as { IS_REACT_ACT_ENVIRONMENT?: boolean }).IS_REACT_ACT_ENVIRONMENT = true;
  mockFiles.clear();
  await AsyncStorage.clear();
  jest.clearAllMocks();
  mockVersion.mockReset().mockResolvedValue(1);
  mockPage.mockReset().mockImplementation(async (after) => after ? [] : [row, rowB]);
});
afterEach(async () => { await act(async () => renderer?.unmount()); });

it('downloads all pages before any reader is opened and serves both representations without further queries', async () => {
  mockPage.mockImplementation(async (after) => after === undefined ? [row] : after === 'a' ? [rowB] : []);
  await launch();
  expect(catalog.contents.map((doc) => doc.id)).toEqual(['a', 'b']);
  expect(mockPage.mock.calls).toEqual([[undefined], ['a'], ['b']]);
  expect(catalog.contents[0]).toMatchObject({ paragraphs: row.reader_blocks, verificationStatus: 'needs_review' });
  const requests = mockPage.mock.calls.length;
  await act(async () => renderer.update(<ReaderCatalogProvider><Screen slug="text-b" /></ReaderCatalogProvider>));
  expect(reader.content?.paragraphs[0].translation_en).toBe('English sample');
  expect(mockVersion).toHaveBeenCalledTimes(2);
  expect(mockPage).toHaveBeenCalledTimes(requests);
});

it('only queries the version after restart, including a confirmed empty catalog', async () => {
  mockPage.mockResolvedValue([]);
  await launch();
  mockSelect.mockClear(); mockVersion.mockClear(); mockPage.mockClear(); mockWrite.mockClear();
  await restart();
  expect(mockSelect.mock.calls).toEqual([['version']]);
  expect(mockVersion).toHaveBeenCalledTimes(1);
  expect(mockPage).not.toHaveBeenCalled();
  expect(mockWrite).not.toHaveBeenCalled();
  expect(catalog.isLoading).toBe(false);
});

it('keeps more than 20 large texts, including unopened ones, across an offline restart', async () => {
  const rows = Array.from({ length: 24 }, (_, i) => ({
    ...row, id: String(i), slug: 'long-' + i,
    reader_blocks: [{ arabic: '', transliteration: '', translation_de: 'x'.repeat(30000) }],
  }));
  mockPage.mockImplementation(async (after) => after ? [] : rows);
  await launch();
  mockVersion.mockRejectedValue(new Error('Network request failed'));
  mockPage.mockClear();
  await restart('long-0');
  expect(catalog.contents).toHaveLength(24);
  expect(reader.content?.paragraphs[0].translation_de).toHaveLength(30000);
  expect(mockPage).not.toHaveBeenCalled();
  expect(reader.errorKind).toBe('offline');
});

it('keeps an older catalog available offline and reloads all source links at the same server version', async () => {
  await launch('text-a');
  for (const key of mockFiles.keys()) {
    mockFiles.set(key, JSON.stringify({ version: 1, contents: catalog.contents }));
  }
  const sourceUrl = 'https://example.invalid/source';
  const additionalUrl = 'https://example.invalid/another-source';
  mockVersion.mockRejectedValueOnce(new Error('Network request failed'));
  mockPage.mockImplementation(async (after) => after ? [] : [
    { ...row, source_url: sourceUrl, additional_source_urls: [additionalUrl] },
  ]);
  await restart('text-a');
  expect(reader.content?.paragraphs).toEqual(row.reader_blocks);
  await act(async () => catalog.refresh());
  expect(reader.content?.sources?.map(({ url }) => url)).toEqual([sourceUrl, additionalUrl]);
});

it('installs an entire changed version and removes withdrawn texts', async () => {
  await launch();
  mockVersion.mockResolvedValue(2);
  mockPage.mockImplementation(async (after) => after ? [] : [{ ...rowB, title: 'Updated' }]);
  await restart('text-a');
  expect(reader.content).toBeUndefined();
  expect(catalog.contents.map((doc) => doc.title)).toEqual(['Updated']);
  mockPage.mockClear();
  await restart('text-b');
  expect(reader.content?.title).toBe('Updated');
  expect(mockPage).not.toHaveBeenCalled();
});

it.each(['page', 'disk'])('retains the previous complete version on a %s failure and retries next launch', async (failure) => {
  await launch();
  mockVersion.mockResolvedValue(2);
  const changed = { ...rowB, title: 'Updated' };
  if (failure === 'page') {
    mockPage.mockResolvedValueOnce([changed]).mockRejectedValueOnce(new Error('Download interrupted'));
  } else {
    mockWrite.mockRejectedValueOnce(new Error('Disk full'));
  }
  await restart('text-a');
  expect(reader.content?.paragraphs).toEqual(row.reader_blocks);
  expect(catalog.error).toBeTruthy();
  mockPage.mockImplementation(async (after) => after ? [] : [changed]);
  await restart('text-b');
  expect(reader.content?.title).toBe('Updated');
  expect(catalog.contents).toHaveLength(1);
});

it('discards pages from a version that changes during download', async () => {
  mockVersion.mockResolvedValueOnce(1).mockResolvedValue(2);
  mockPage.mockResolvedValueOnce([row]).mockResolvedValueOnce([]).mockResolvedValueOnce([rowB]).mockResolvedValueOnce([]);
  await launch('text-b');
  expect(catalog.contents.map((doc) => doc.id)).toEqual(['b']);
  expect(reader.content?.paragraphs[0].translation_en).toBe('English sample');
  expect(mockWrite).toHaveBeenCalledTimes(1);
});

it('recovers a legacy partial cache offline and upgrades it even when the server starts at version one', async () => {
  await launch();
  const [first, second] = catalog.contents;
  await AsyncStorage.clear();
  await AsyncStorage.setItem(legacyReaderKey, JSON.stringify({ hasCatalogSnapshot: true,
    contents: [first, { ...second, paragraphs: [] }] }));
  mockVersion.mockRejectedValueOnce(new Error('Network request failed'));
  await restart('text-a');
  expect(reader.content?.paragraphs).toEqual(row.reader_blocks);
  await act(async () => catalog.refresh());
  expect(catalog.contents[1].paragraphs).toHaveLength(1);
  expect(await AsyncStorage.getItem(legacyReaderKey)).toBeNull();
});

it('repairs a damaged snapshot and rejects malformed or private data', async () => {
  await launch();
  for (const key of mockFiles.keys()) mockFiles.set(key, '{');
  mockPage.mockClear();
  await restart('text-b');
  expect(mockPage).toHaveBeenCalled();
  expect(reader.content?.id).toBe('b');
  expect(parsePublishedReaderCache([null])).toBeUndefined();
  expect(parsePublishedReaderCache([{ ...catalog.contents[0], verificationStatus: 'draft' }])).toBeUndefined();
});

it('shares one in-flight synchronization across retries', async () => {
  await launch();
  let finish!: (version: number) => void;
  mockVersion.mockClear().mockImplementationOnce(() => new Promise((resolve) => { finish = resolve; }));
  await act(async () => {
    const first = catalog.refresh();
    expect(catalog.refresh()).toBe(first);
    await Promise.resolve();
    await Promise.resolve();
    finish(1);
    await first;
  });
  expect(mockVersion).toHaveBeenCalledTimes(1);
});
