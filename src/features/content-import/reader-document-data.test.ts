import { beforeEach, expect, it, jest } from '@jest/globals';

import type { ReligiousContentRecord } from '@/domain/database';
import { loadPublishedReligiousContent } from '@/features/reader/religious-content-source';
import { listReaderDrafts, newReaderDraft, readReaderDraft, saveReaderDraft } from './reader-content-admin';

const mockRead = jest.fn<() => Promise<{ data: unknown; error: Error | null }>>();
const mockFrom = jest.fn<(table: string) => void>();
const mockSelect = jest.fn<(columns: string) => void>();
const mockEq = jest.fn<(column: string, value: unknown) => void>();
const mockRpc = jest.fn<(...args: unknown[]) => Promise<{ data: ReligiousContentRecord; error: Error | null }>>();
jest.mock('@/features/auth/supabase', () => ({ supabase: {
  from: (table: string) => {
    mockFrom(table);
    const query = {
      select: (columns: string) => { mockSelect(columns); return query; },
      eq: (column: string, value: unknown) => { mockEq(column, value); return query; },
      order: () => query, range: () => query, abortSignal: () => query,
      maybeSingle: () => mockRead(), single: () => mockRead(),
      then: (resolve: (value: unknown) => unknown, reject: (error: unknown) => unknown) => mockRead().then(resolve, reject),
    };
    return query;
  },
  rpc: (...args: unknown[]) => mockRpc(...args),
} }));
jest.mock('@/features/reader/imported-content-catalog', () => ({ usePublishedReaderCache: jest.fn() }));

const row: ReligiousContentRecord = {
  id: 'document-test', slug: 'document-test', title: 'Synthetic document', content_type: 'instruction',
  content_policy: 'pending_rights_review', verification_status: 'needs_review', is_imported: true,
  is_published: true, language: 'Arabic / English', notes: '', source_references: ['synthetic'],
  reviewed_at: null, reviewed_by: null, version: '1', created_at: '2026-11-14', updated_at: '2026-11-14',
  body: 'نص تجريبي\n*latin sample*\nEnglish sample', translation_language: 'en', reader_blocks: null,
};
beforeEach(() => { jest.clearAllMocks(); mockRead.mockReset(); });

it('loads a whole pasted body only when no edited blocks are available', async () => {
  const body = Array.from({ length: 1200 }, (_, i) => `نص تجريبي\n*latin ${i}*\nEnglish ${i}`).join('\n\n');
  mockRead.mockResolvedValueOnce({ data: { ...row, body: undefined }, error: null });
  mockRead.mockResolvedValueOnce({ data: { body }, error: null });
  const result = await loadPublishedReligiousContent(row.slug);
  expect(result?.paragraphs).toHaveLength(1200);
  expect(result?.paragraphs[1199]).toMatchObject({ transliteration: 'latin 1199', translation_en: 'English 1199', translation_de: '' });
  expect(mockFrom.mock.calls).toEqual([['religious_contents'], ['religious_contents']]);
  expect(mockSelect.mock.calls[0][0].split(',')).not.toContain('body');
  expect(mockSelect.mock.calls[1][0]).toBe('body');
  expect(mockEq).toHaveBeenCalledWith('updated_at', row.updated_at);
});

it('loads edited paragraphs in one read without transferring the duplicate body', async () => {
  const blocks = [{ arabic: 'نص تجريبي', transliteration: 'latin', translation_de: '', translation_en: 'English only' }];
  mockRead.mockResolvedValueOnce({ data: { ...row, reader_blocks: blocks, body: undefined }, error: null });
  expect((await loadPublishedReligiousContent(row.slug))?.paragraphs).toEqual(blocks);
  expect(mockFrom).toHaveBeenCalledTimes(1);
  expect(mockSelect.mock.calls[0][0].split(',')).not.toContain('body');
});

it('retries a changed plain document instead of combining mismatching versions', async () => {
  mockRead.mockResolvedValueOnce({ data: { ...row, body: undefined }, error: null });
  mockRead.mockResolvedValueOnce({ data: null, error: null });
  const blocks = [{ kind: 'note', arabic: '', transliteration: '', translation_de: 'New edited note' }];
  mockRead.mockResolvedValueOnce({ data: { ...row, updated_at: '2026-11-15', reader_blocks: blocks, body: undefined }, error: null });
  const result = await loadPublishedReligiousContent(row.slug);
  expect(result?.paragraphs).toEqual(blocks);
  expect(result?.updatedAt).toBe('2026-11-15');
  expect(mockFrom).toHaveBeenCalledTimes(3);
});

it('returns no document when it is withdrawn between the metadata and body reads', async () => {
  mockRead.mockResolvedValueOnce({ data: { ...row, body: undefined }, error: null });
  mockRead.mockResolvedValueOnce({ data: null, error: null });
  mockRead.mockResolvedValueOnce({ data: null, error: null });
  await expect(loadPublishedReligiousContent(row.slug)).resolves.toBeUndefined();
});

it('reopens exact edited blocks and private originals without any paragraph queries', async () => {
  const edited = [{ kind: 'note', translation_de: '**Edited German**', arabic: '', transliteration: '' }];
  mockRead.mockResolvedValueOnce({ data: { ...row, reader_blocks: edited }, error: null });
  mockRead.mockResolvedValueOnce({ data: { raw_text: 'Private original', raw_german: '', unresolved_blocks: [] }, error: null });
  const result = await readReaderDraft(row.id);
  expect(result.paragraphs).toEqual(edited);
  expect(result.rawText).toBe('Private original');
  expect(mockFrom.mock.calls).toEqual([['religious_contents'], ['religious_content_imports']]);
});

it('opens a directly pasted German document even without a private import record', async () => {
  mockRead.mockResolvedValueOnce({ data: { ...row, body: 'نص تجريبي\nlatin\nDeutsch', translation_language: 'de' }, error: null });
  mockRead.mockResolvedValueOnce({ data: null, error: null });
  const result = await readReaderDraft(row.id);
  expect(result).toMatchObject({ translationLanguage: 'de', rawText: 'نص تجريبي\nlatin\nDeutsch',
    paragraphs: [expect.objectContaining({ translation_de: 'Deutsch', translation_en: '' })] });
});

it('lists metadata without downloading document bodies and layouts', async () => {
  mockRead.mockResolvedValueOnce({ data: [row], error: null });
  await expect(listReaderDrafts()).resolves.toEqual([row]);
  const columns = mockSelect.mock.calls[0][0].split(',');
  expect(columns).not.toContain('body');
  expect(columns).not.toContain('reader_blocks');
  expect(columns).toContain('updated_at');
});

it('passes the selected translation language with edits while retaining the original separately', async () => {
  mockRpc.mockResolvedValueOnce({ data: row, error: null });
  const draft = { ...newReaderDraft(), translationLanguage: 'de' as const, rawText: 'Private original',
    paragraphs: [{ arabic: 'نص تجريبي', transliteration: 'latin', translation_de: 'Edited German' }] };
  await saveReaderDraft(draft, false);
  expect(mockRpc).toHaveBeenCalledWith('admin_save_reader_content', expect.objectContaining({
    p_content: expect.objectContaining({ translation_language: 'de' }),
    p_paragraphs: draft.paragraphs, p_raw_text: 'Private original',
  }));
});
