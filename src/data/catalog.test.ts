import { describe, expect, it } from '@jest/globals';

import { searchCatalog } from '@/data/catalog';
import { allPlaces } from '@/data/places';
import { getRecommendedActsForPlace, recommendedActs } from '@/data/recommendedActs';
import {
  getReligiousContentBySlug,
  religiousContent,
} from '@/data/religiousContent';
import { sourceReferences } from '@/data/sourceReferences';
import { localizeRecommendedAct } from '@/features/i18n/localizedData';

function expectUnique(values: string[]) {
  expect(new Set(values).size).toBe(values.length);
}

const expectedPlaceIds = [
  'place-imam-hussain',
  'place-abul-fadhl-abbas',
  'place-bayn-al-haramayn',
  'place-mukhayyam',
  'place-tall-al-zaynabiyya',
  'place-kaff-al-abbas',
  'place-maqam-ali-al-akbar',
  'place-maqam-abdullah-al-radi',
  'place-maqam-imam-al-mahdi-karbala',
  'place-hur',
  'place-imam-ali',
  'place-wadi-salam',
  'place-masjid-kufa',
  'place-house-imam-ali',
  'place-masjid-sahlah',
  'place-kumayl-ibn-ziyad',
  'place-kadhimayn',
  'place-sayyid-muhammad',
  'place-askari',
];

const researchedIntroPlaceIds = [
  'place-tall-al-zaynabiyya',
  'place-kaff-al-abbas',
  'place-maqam-ali-al-akbar',
  'place-maqam-abdullah-al-radi',
  'place-maqam-imam-al-mahdi-karbala',
  'place-masjid-kufa',
  'place-house-imam-ali',
  'place-kumayl-ibn-ziyad',
  'place-sayyid-muhammad',
];

describe('catalog integrity', () => {
  it('uses unique stable identifiers and slugs', () => {
    expectUnique(allPlaces.map((place) => place.id));
    expectUnique(allPlaces.map((place) => place.slug));
    expectUnique(recommendedActs.map((act) => act.id));
    expectUnique(religiousContent.map((content) => content.id));
    expectUnique(religiousContent.map((content) => content.slug));
    expectUnique(sourceReferences.map((source) => source.id));
  });

  it('contains exactly the requested pilgrimage destinations', () => {
    expect(allPlaces.map((place) => place.id)).toEqual(expectedPlaceIds);
  });

  it('provides source-backed introductions for the newly researched places', () => {
    const linkedSourceIds = new Set(
      sourceReferences.filter((source) => source.url).map((source) => source.id),
    );

    researchedIntroPlaceIds.forEach((id) => {
      const place = allPlaces.find((candidate) => candidate.id === id);

      expect(place).toBeDefined();
      expect(place?.longDescription).not.toMatch(/qualifizierten (Quellen)?prüfung/i);
      expect(place?.sourceReferences.some((sourceId) => linkedSourceIds.has(sourceId))).toBe(true);
      expect(place?.verificationStatus).toBe('needs_review');
    });
  });

  it('keeps every catalog relationship resolvable', () => {
    const actIds = new Set(recommendedActs.map((act) => act.id));
    const contentIds = new Set(religiousContent.map((content) => content.id));
    const placeIds = new Set(allPlaces.map((place) => place.id));
    const sourceIds = new Set(sourceReferences.map((source) => source.id));

    allPlaces.forEach((place) => {
      expect(place.latitude).toBeGreaterThanOrEqual(-90);
      expect(place.latitude).toBeLessThanOrEqual(90);
      expect(place.longitude).toBeGreaterThanOrEqual(-180);
      expect(place.longitude).toBeLessThanOrEqual(180);
      place.recommendedActs.forEach((id) => expect(actIds).toContain(id));
      place.relatedContentIds.forEach((id) => expect(contentIds).toContain(id));
      place.sourceReferences.forEach((id) => expect(sourceIds).toContain(id));
    });

    recommendedActs.forEach((act) => {
      expect(placeIds).toContain(act.recommendedAtPlaceId);
      if (act.contentId) {
        expect(contentIds).toContain(act.contentId);
      }
      act.sourceReferences.forEach((id) => expect(sourceIds).toContain(id));
    });

    religiousContent.forEach((content) => {
      expect(content.paragraphs.length).toBeGreaterThan(0);
      content.paragraphs.forEach((paragraph) => {
        expect(typeof paragraph.arabic).toBe('string');
        expect(typeof paragraph.transliteration).toBe('string');
        expect(typeof paragraph.translation_de).toBe('string');
      });
      content.sourceReferences.forEach((id) => expect(sourceIds).toContain(id));
    });
  });

  it('keeps legacy reader links working after corrected placeholder names', () => {
    expect(getReligiousContentBySlug('general-ziyarah-etiquette-placeholder')?.slug).toBe(
      'ziyarat-arbaeen-placeholder',
    );
    expect(getReligiousContentBySlug('two-rakat-prayer-placeholder')?.slug).toBe(
      'dua-safwan-placeholder',
    );
  });
});

describe('catalog search', () => {
  it('normalizes Latin diacritics', () => {
    expect(searchCatalog('ziyarah', 'places', 'de').length).toBeGreaterThan(0);
  });

  it('normalizes Arabic diacritics and alef variants', () => {
    const plain = searchCatalog('الحسين', 'all', 'ar');
    const withDiacritics = searchCatalog('اَلْحُسَيْن', 'all', 'ar');

    expect(plain.length).toBeGreaterThan(0);
    expect(withDiacritics.map((result) => result.id)).toEqual(
      expect.arrayContaining(plain.map((result) => result.id)),
    );
  });

  it.each(['Kazimkya', 'Samaraa', 'Sayyed Mohamad', 'Kfuf El Abbas', 'Kumeil'])(
    'finds the supplied spelling %s',
    (query) => {
      expect(searchCatalog(query, 'places', 'de').length).toBeGreaterThan(0);
    },
  );

  it('only includes places and reading texts in the all filter', () => {
    expect(searchCatalog('', 'all')).toEqual([
      ...searchCatalog('', 'places'),
      ...searchCatalog('', 'content'),
    ]);
    expect(searchCatalog('Gebet mit zwei Rakʿah verrichten', 'all')).toEqual([]);
  });
});

describe('place recommendations', () => {
  it.each([
    { language: 'de', instruction: 'Verrichte an jedem Maqam ein Gebet mit zwei Rakʿah (Gebetsabschnitten).' },
    { language: 'en', instruction: 'Offer a prayer of two rakʿahs at each maqam.' },
    { language: 'ar', instruction: 'صلِّ ركعتين عند كل مقام.' },
  ] as const)(
    'provides the same prayer recommendation for each Maqam destination in $language',
    ({ language, instruction }) => {
      const prayers = allPlaces
        .flatMap(getRecommendedActsForPlace)
        .map((act) => localizeRecommendedAct(act, language))
        .filter((act) => act.shortInstruction === instruction);

      expect(prayers.map((prayer) => prayer.id)).toEqual([
        'act-two-rakat-maqam-place-tall-al-zaynabiyya',
        'act-two-rakat-maqam-place-kaff-al-abbas',
        'act-two-rakat-maqam-place-maqam-ali-al-akbar',
        'act-two-rakat-maqam-place-maqam-abdullah-al-radi',
        'act-two-rakat-maqam-place-maqam-imam-al-mahdi-karbala',
        'act-two-rakat-maqam-place-masjid-kufa',
        'act-two-rakat-maqam-place-masjid-sahlah',
      ]);
    },
  );
});
