import type { ReligiousContentRecord } from '@/domain/database';
import type { ReligiousContent, ReligiousContentType } from '@/domain/types';
import { importMixedText } from '@/features/content-import/import-text';

// Lists must not download every full document (up to several MB per entry).
export const religiousContentMetadataColumns = 'id,slug,title,content_type,language,notes,source_references,verification_status,content_policy,reviewed_by,reviewed_at,version,is_published,created_at,updated_at,is_imported,place_ids,source_title,source_url' as const;

const religiousContentTypes: ReligiousContentType[] = [
  'dua',
  'ziyarah',
  'salawat',
  'surah',
  'instruction',
];

export function mapReligiousContentMetadata(
  content: ReligiousContentRecord,
): ReligiousContent | undefined {
  const isReviewed = content.verification_status === 'verified' && content.content_policy === 'approved_for_offline';
  const isUnreviewedImport = content.is_imported === true && content.verification_status === 'needs_review'
    && content.content_policy === 'pending_rights_review';
  if (
    !content.is_published ||
    !religiousContentTypes.includes(content.content_type) ||
    (!isReviewed && !isUnreviewedImport)
  ) {
    return undefined;
  }

  return {
    isRemote: true,
    isImported: content.is_imported === true,
    contentPolicy: content.content_policy,
    updatedAt: content.updated_at,
    placeIds: content.place_ids ?? [],
    sources: content.source_title || content.source_url ? [{
      id: `import-${content.id}`, title: content.source_title || content.source_url || '', url: content.source_url || undefined,
      notes: '', contentPolicy: content.content_policy,
    }] : content.is_imported ? [] : undefined,
    id: content.id,
    language: content.language,
    notes: content.notes,
    paragraphs: [],
    reviewedAt: content.reviewed_at ?? undefined,
    reviewedBy: content.reviewed_by ?? undefined,
    slug: content.slug,
    sourceReferences: content.source_references,
    title: content.title,
    type: content.content_type,
    verificationStatus: content.verification_status,
    version: content.version,
  };
}

export function mapReligiousContentDocument(content: ReligiousContentRecord): ReligiousContent | undefined {
  const metadata = mapReligiousContentMetadata(content);
  const paragraphs = readReaderParagraphs(content);
  if (!metadata || !paragraphs.length) return undefined;
  return { ...metadata, paragraphs };
}

export function readReaderParagraphs(content: ReligiousContentRecord) {
  // Editor corrections are an ordered part of this document, never separate rows.
  // Direct changes to body/language clear this optional layout in the database.
  return content.reader_blocks?.map((block) => ({ ...block,
    arabic: block.arabic ?? '', transliteration: block.transliteration ?? '', translation_de: block.translation_de ?? '',
  })) ?? importMixedText(content.body ?? '', content.translation_language ?? 'en').paragraphs;
}
