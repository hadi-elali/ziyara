import { beforeEach, expect, it, jest } from '@jest/globals';

import type { ReligiousContentRecord } from '@/domain/database';
import { mapReligiousContentDocument } from '@/features/reader/religious-content-mapping';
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

const row: ReligiousContentRecord = {
  id: 'document-test', slug: 'document-test', title: 'Synthetic document', content_type: 'instruction',
  content_policy: 'pending_rights_review', verification_status: 'needs_review', is_imported: true,
  is_published: true, language: 'Arabic / English', notes: '', source_references: ['synthetic'],
  reviewed_at: null, reviewed_by: null, version: '1', created_at: '2026-11-14', updated_at: '2026-11-14',
  body: 'نص تجريبي\n*latin sample*\nEnglish sample', translation_language: 'en', reader_blocks: null,
};
beforeEach(() => { jest.clearAllMocks(); mockRead.mockReset(); });

it('reopens exact edited blocks and private originals without any paragraph queries', async () => {
  const edited = [{ kind: 'note', translation_de: '**Edited German**', arabic: '', transliteration: '' }];
  mockRead.mockResolvedValueOnce({ data: { ...row, reader_blocks: edited }, error: null });
  mockRead.mockResolvedValueOnce({ data: { raw_text: 'Private original', raw_german: '', unresolved_blocks: [] }, error: null });
  const result = await readReaderDraft(row.id);
  expect(result.paragraphs).toEqual(edited);
  expect(result.rawText).toBe('Private original');
  expect(mockFrom.mock.calls).toEqual([['religious_contents'], ['religious_content_imports']]);
  expect(mockEq.mock.calls).toEqual([['id', row.id], ['is_imported', true], ['content_id', row.id]]);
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

it('retains the original source link and extra links in the editor and published document', async () => {
  const firstUrl = 'https://example.invalid/source';
  const otherUrl = 'https://example.invalid/another-source';
  const legacy = { ...row, source_title: firstUrl, source_url: firstUrl };
  mockRead.mockResolvedValueOnce({ data: legacy, error: null }).mockResolvedValueOnce({ data: null, error: null });
  const draft = await readReaderDraft(row.id);
  expect(draft.sourceUrls).toBe(firstUrl);

  const updated = { ...legacy, additional_source_urls: [otherUrl] };
  mockRpc.mockResolvedValueOnce({ data: updated, error: null });
  const saved = await saveReaderDraft({ ...draft, sourceUrls: ` ${firstUrl}\r\n\r\n ${otherUrl}\n${firstUrl} ` }, true);
  expect(mockRpc).toHaveBeenCalledWith('admin_save_reader_content', expect.objectContaining({
    p_content: expect.objectContaining({ source_url: firstUrl, additional_source_urls: [otherUrl] }),
  }));
  expect(mapReligiousContentDocument(saved)?.sources?.map(({ url }) => url)).toEqual([firstUrl, otherUrl]);

  mockRead.mockResolvedValueOnce({ data: saved, error: null }).mockResolvedValueOnce({ data: null, error: null });
  expect((await readReaderDraft(row.id)).sourceUrls).toBe(`${firstUrl}\n${otherUrl}`);
});
