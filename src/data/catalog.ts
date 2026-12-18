import type { Place, ReligiousContent, VerificationStatus } from '@/domain/types';
import { allPlaces } from '@/data/places';
import { religiousContent } from '@/data/religiousContent';
import { getSourceReferencesByIds } from '@/data/sourceReferences';
import { translate, type Language } from '@/features/i18n/i18n';
import {
  formatPlaceLocation,
  localizePlace,
  localizeReligiousContent,
  localizeSourceReferences,
} from '@/features/i18n/localizedData';

export type SearchFilter = 'all' | 'places' | 'content';

type SearchResultBase = {
  id: string;
  slug: string;
  subtitle: string;
  title: string;
};

export type SearchResult =
  | (SearchResultBase & {
      kind: 'place';
      description: string;
      verificationStatus: VerificationStatus;
    })
  | (SearchResultBase & { kind: 'content' });

function normalize(value: string) {
  return value
    .normalize('NFKD')
    .replace(/\p{M}/gu, '')
    .replace(/ـ/g, '')
    .replace(/[إأآٱ]/g, 'ا')
    .replace(/ى/g, 'ي')
    .replace(/ؤ/g, 'و')
    .replace(/ئ/g, 'ي')
    .trim()
    .toLocaleLowerCase();
}

function matches(query: string, fields: string[]) {
  const normalizedQuery = normalize(query);
  if (!normalizedQuery) return true;
  return fields.some((field) => normalize(field).includes(normalizedQuery));
}

function sourceSearchFields(sourceIds: string[], language: Language) {
  return localizeSourceReferences(getSourceReferencesByIds(sourceIds), language).flatMap((source) => [
    source.title,
    source.bookOrWebsite ?? '',
    source.url ?? '',
    source.quotedExcerpt ?? '',
    source.notes,
  ]);
}

export function searchCatalog(
  query: string,
  filter: SearchFilter,
  language: Language = 'de',
  publishedContents: ReligiousContent[] = [],
  places: Place[] = allPlaces,
): SearchResult[] {
  const placeResults =
    filter === 'all' || filter === 'places'
      ? places
          .map((place) => localizePlace(place, language))
          .filter((place) =>
            matches(query, [
              place.name,
              place.shortDescription,
              place.longDescription,
              formatPlaceLocation(place, language, true),
              place.city,
              place.category,
              ...place.alternativeNames,
              ...sourceSearchFields(place.sourceReferences, language),
            ]),
          )
          .map((place) => ({
            description: place.shortDescription,
            id: place.id,
            kind: 'place' as const,
            slug: place.slug,
            subtitle: formatPlaceLocation(place, language),
            title: place.name,
            verificationStatus: place.verificationStatus,
          }))
      : [];

  const contentResults =
    filter === 'all' || filter === 'content'
      ? [...religiousContent.filter((local) => !publishedContents.some((item) => item.slug === local.slug || item.id === local.id)),
          ...publishedContents]
          .map((content) => localizeReligiousContent(content, language))
          .filter((content) =>
            matches(query, [
              content.title,
              ...places.filter((place) => content.placeIds?.includes(place.id)).flatMap((place) => [place.name, place.city]),
              ...(content.sources ?? []).flatMap((source) => [source.title, source.url ?? '']),
              ...content.paragraphs.flatMap((paragraph) => [
                paragraph.arabic,
                paragraph.transliteration,
                paragraph.translation_de,
                paragraph.translation_en ?? '',
              ]),
              ...sourceSearchFields(content.sourceReferences, language),
            ]),
          )
          .map((content) => ({
            id: content.id,
            kind: 'content' as const,
            slug: content.slug,
            subtitle: translate(language, 'labels.readerText'),
            title: content.title,
          }))
      : [];

  return [...placeResults, ...contentResults];
}
