import { describe, expect, it } from '@jest/globals';

import type { ReligiousContentRecord } from '@/domain/database';
import type { TextParagraph } from '@/domain/types';
import { mapReligiousContentDocument } from '@/features/reader/religious-content-mapping';

const content: ReligiousContentRecord = {
  content_policy: 'approved_for_offline',
  content_type: 'dua',
  created_at: '2026-09-14T00:00:00.000Z',
  id: 'structured-test',
  is_published: true,
  language: 'Arabisch',
  notes: 'Test notes',
  reviewed_at: '2026-09-14T00:00:00.000Z',
  reviewed_by: 'Reviewer',
  slug: 'structured-test',
  source_references: ['source-id'],
  title: 'Structured test',
  updated_at: '2026-09-14T00:00:00.000Z',
  verification_status: 'verified',
  version: '1.0.0',
};

const paragraphs: TextParagraph[] = [
  { kind: 'text', arabic: 'نص تجريبي أول', transliteration: 'Latin 0', translation_de: 'Deutsch 0' },
  { kind: 'text', arabic: 'نص تجريبي ثان', transliteration: 'Latin 1', translation_de: 'Deutsch 1', translation_en: 'English 1' },
];
const document = { ...content, body: 'Body kept with the complete document', reader_blocks: paragraphs };

describe('religious content database mapping', () => {
  it('keeps the exact ordered layout from the single document, including both translations', () => {
    expect(mapReligiousContentDocument(document)?.paragraphs).toEqual(paragraphs);
  });
  it('creates cards directly from a whole pasted body without stored layout', () => {
    const body = 'نص تجريبي أول\n*latin one*\nEnglish one\n\nنص تجريبي ثان\nlatin two\nEnglish two';
    expect(mapReligiousContentDocument({ ...content, body })?.paragraphs).toMatchObject([
      { arabic: 'نص تجريبي أول', transliteration: 'latin one', translation_en: 'English one', translation_de: '' },
      { arabic: 'نص تجريبي ثان', transliteration: 'latin two', translation_en: 'English two', translation_de: '' },
    ]);
  });
  it('uses German for the translation when the document says de', () => {
    expect(mapReligiousContentDocument({ ...content, body: 'نص تجريبي\n*latin*\nDeutsche Übersetzung',
      translation_language: 'de', reader_blocks: null })?.paragraphs).toMatchObject([
      { transliteration: 'latin', translation_de: 'Deutsche Übersetzung', translation_en: '' },
    ]);
  });
  it('preserves edited introductions, notes, Markdown and literal pronunciation marks', () => {
    const edited: TextParagraph[] = [
      { kind: 'introduction', arabic: '', transliteration: '', translation_de: '**Intro**' },
      { ...paragraphs[0], transliteration: "latin `mark", translation_en: '*Edited English*' },
      { kind: 'note', arabic: '', transliteration: '', translation_de: 'Note\nSecond line' },
    ];
    expect(mapReligiousContentDocument({ ...document, reader_blocks: edited })?.paragraphs).toEqual(edited);
  });
  it('rejects incomplete or unverified remote content', () => {
    expect(mapReligiousContentDocument(content)).toBeUndefined();
    expect(
      mapReligiousContentDocument({ ...document, verification_status: 'needs_review' }),
    ).toBeUndefined();
  });
  it('loads a published import without pretending that it was verified', () => {
    const imported = mapReligiousContentDocument({ ...content, is_imported: true,
      verification_status: 'needs_review', content_policy: 'pending_rights_review',
      reviewed_at: null, reviewed_by: null, source_title: '', source_url: '',
      source_references: ['editorial-review-required'],
      reader_blocks: paragraphs,
    });
    expect(imported).toMatchObject({ isImported: true, verificationStatus: 'needs_review',
      contentPolicy: 'pending_rights_review', sources: [], sourceReferences: ['editorial-review-required'] });
    expect(imported?.reviewedAt).toBeUndefined();
    expect(imported?.reviewedBy).toBeUndefined();
  });
  it('does not expose an unpublished or rejected import', () => {
    const row = { ...content, is_imported: true, verification_status: 'needs_review' as const, content_policy: 'pending_rights_review' as const };
    expect(mapReligiousContentDocument({ ...row, reader_blocks: paragraphs, is_published: false })).toBeUndefined();
    expect(mapReligiousContentDocument({ ...row, reader_blocks: paragraphs, verification_status: 'rejected' })).toBeUndefined();
  });
});
