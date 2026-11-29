import { getReligiousContentBySlug } from '@/data/religiousContent';
import { useReaderCatalog } from './reader-catalog';

export function useReligiousContent(slug?: string) {
  const { contents, isLoading, error, errorKind, refresh } = useReaderCatalog();
  const cached = contents.find((item) => item.slug === slug && item.paragraphs.length > 0);
  return { content: cached ?? getReligiousContentBySlug(slug), errorKind, errorMessage: error, isLoading, refresh };
}
