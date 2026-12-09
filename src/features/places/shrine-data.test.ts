import { describe, expect, it } from '@jest/globals';
import { searchCatalog } from '@/data/catalog';
import type { ShrinePlaceRecord } from '@/domain/database';
import { localizePlace } from '@/features/i18n/localizedData';
import { mapShrinePlace, newShrineDraft, parseCoordinate, parseShrineCache, shrineDraftError } from './shrine-data';

const row: ShrinePlaceRecord = {
  id: 'custom-test-12345678', slug: 'schrein-custom-test-12345678', name: 'Synthetic shrine',
  city: 'Teststadt', province: '', description: 'Synthetic description', latitude: 32.5, longitude: 44,
  source_url: 'https://example.invalid/source', image_url: 'https://example.invalid/image.jpg',
  verification_status: 'needs_review', created_at: '2026-11-13T12:00:00Z',
};

describe('Schrein-Eingaben und Katalog', () => {
  it.each([['32,5', 32.5], ['-44.25', -44.25], ['0', 0], ['', null], [' ', null], ['Infinity', null], ['12x', null], ['1,2,3', null]])(
    'parses coordinate %s without silently coercing missing or invalid values', (input, expected) => {
      expect(parseCoordinate(input as string)).toBe(expected);
    });

  it('requires name, city and both coordinates and validates ranges and image attribution', () => {
    const draft = { ...newShrineDraft(), name: 'Test', city: 'Teststadt', latitude: '0', longitude: '0' };
    expect(shrineDraftError(draft)).toBeNull();
    expect(shrineDraftError({ ...draft, latitude: '' })).toBe('shrines.invalidLatitude');
    expect(shrineDraftError({ ...draft, latitude: '91' })).toBe('shrines.invalidLatitude');
    expect(shrineDraftError({ ...draft, longitude: '-181' })).toBe('shrines.invalidLongitude');
    expect(shrineDraftError({ ...draft, sourceUrl: 'javascript:alert(1)' })).toBe('shrines.invalidUrl');
    expect(shrineDraftError({ ...draft, imageUrl: row.image_url })).toBe('shrines.imageSourceRequired');
  });

  it('rejects corrupt, duplicated and falsely verified cache entries', () => {
    expect(parseShrineCache([row])).toEqual([row]);
    expect(parseShrineCache([row, row])).toBeUndefined();
    expect(parseShrineCache([{ ...row, verification_status: 'verified' }])).toBeUndefined();
    expect(parseShrineCache([{ ...row, latitude: null }])).toBeUndefined();
    expect(parseShrineCache([{ ...row, image_url: 'file:///etc/passwd' }])).toBeUndefined();
    expect(parseShrineCache([{ ...row, slug: 'shrine-imam-hussain' }])).toBeUndefined();
  });

  it('keeps admin descriptions and actual review status in every language and makes new cities searchable', () => {
    const place = mapShrinePlace(row);
    expect(place.verificationStatus).toBe('needs_review');
    expect(place.sourceReferences).toContain('editorial-review-required');
    for (const language of ['de', 'en', 'ar'] as const) {
      expect(localizePlace(place, language).longDescription).toBe(row.description);
      expect(searchCatalog(row.city, 'places', language, [], [place])).toEqual([
        expect.objectContaining({ id: row.id, slug: row.slug, title: row.name }),
      ]);
    }
    expect(place.images[0].source.url).toBe(row.source_url);
  });

  it('uses the bundled Sharifa photo and translates its caption while respecting an admin image URL', () => {
    const id = 'custom-sharifa-bint-al-hasan-hilla';
    const sharifa = { ...row, id, slug: `schrein-${id}` };
    const place = mapShrinePlace({ ...sharifa, image_url: '' });

    expect(place.images).toEqual([
      expect.objectContaining({
        asset: expect.anything(),
        source: { title: 'Duas.org', url: 'https://www.duas.org/lsharifa.jpg' },
      }),
    ]);
    expect(localizePlace(place, 'en').images[0].description).toContain('Interior');
    expect(localizePlace(place, 'ar').images[0].description).toContain('شريفة بنت الحسن');
    expect(localizePlace(place, 'en').longDescription).toBe(row.description);

    const overridden = localizePlace(mapShrinePlace(sharifa), 'en');
    expect(overridden.images[0]).toMatchObject({ uri: row.image_url, description: row.name });
  });
});
