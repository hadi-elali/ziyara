import { shrinePlaceImages } from '@/data/placeImages';
import type { ShrinePlaceRecord } from '@/domain/database';
import type { Place } from '@/domain/types';

export type ShrineDraft = {
  id: string;
  name: string;
  city: string;
  province: string;
  description: string;
  latitude: string;
  longitude: string;
  sourceUrl: string;
  imageUrl: string;
};

export function newShrineDraft(): ShrineDraft {
  return {
    id: `custom-${Date.now().toString(36)}-${Math.random().toString(36).slice(2, 10)}`,
    name: '', city: '', province: '', description: '', latitude: '', longitude: '', sourceUrl: '', imageUrl: '',
  };
}

export function parseCoordinate(value: string): number | null {
  const normalized = value.trim().replace(',', '.');
  if (!/^[+-]?(?:\d+(?:\.\d*)?|\.\d+)$/.test(normalized)) return null;
  const coordinate = Number(normalized);
  return Number.isFinite(coordinate) ? coordinate : null;
}

export function isWebUrl(value: string) {
  if (!value) return true;
  if (value.length > 2000 || /\s/.test(value)) return false;
  try {
    const url = new URL(value);
    return (url.protocol === 'https:' || url.protocol === 'http:') && Boolean(url.hostname);
  } catch { return false; }
}

export function shrineDraftError(draft: ShrineDraft): string | null {
  if (draft.name.trim().length < 2 || draft.name.trim().length > 200) return 'shrines.invalidName';
  if (draft.city.trim().length < 2 || draft.city.trim().length > 100) return 'shrines.invalidCity';
  if (draft.province.trim().length > 100 || draft.description.trim().length > 10000) return 'shrines.tooLong';
  const latitude = parseCoordinate(draft.latitude);
  const longitude = parseCoordinate(draft.longitude);
  if (latitude === null || latitude < -90 || latitude > 90) return 'shrines.invalidLatitude';
  if (longitude === null || longitude < -180 || longitude > 180) return 'shrines.invalidLongitude';
  if (!isWebUrl(draft.sourceUrl.trim()) || !isWebUrl(draft.imageUrl.trim())) return 'shrines.invalidUrl';
  if (draft.imageUrl.trim() && !draft.sourceUrl.trim()) return 'shrines.imageSourceRequired';
  return null;
}

export function isShrinePlaceRecord(value: unknown): value is ShrinePlaceRecord {
  if (!value || typeof value !== 'object') return false;
  const row = value as Partial<ShrinePlaceRecord>;
  return typeof row.id === 'string' && /^custom-[a-z0-9-]{8,100}$/.test(row.id)
    && row.slug === `schrein-${row.id}` && row.verification_status === 'needs_review'
    && typeof row.name === 'string' && row.name.trim().length >= 2 && row.name.length <= 200
    && typeof row.city === 'string' && row.city.trim().length >= 2 && row.city.length <= 100
    && typeof row.province === 'string' && row.province.length <= 100
    && typeof row.description === 'string' && row.description.length <= 10000
    && typeof row.latitude === 'number' && Number.isFinite(row.latitude) && Math.abs(row.latitude) <= 90
    && typeof row.longitude === 'number' && Number.isFinite(row.longitude) && Math.abs(row.longitude) <= 180
    && typeof row.source_url === 'string' && isWebUrl(row.source_url)
    && typeof row.image_url === 'string' && isWebUrl(row.image_url)
    && (!row.image_url || Boolean(row.source_url)) && typeof row.created_at === 'string';
}

export function parseShrineCache(value: unknown): ShrinePlaceRecord[] | undefined {
  return Array.isArray(value) && value.every(isShrinePlaceRecord)
    && new Set(value.map((row) => row.id)).size === value.length ? value : undefined;
}

export function mapShrinePlace(row: ShrinePlaceRecord): Place {
  return {
    id: row.id, slug: row.slug, name: row.name, city: row.city, province: row.province,
    country: 'Iraq', category: 'shrine', latitude: row.latitude, longitude: row.longitude,
    shortDescription: row.description, longDescription: row.description, historicalNotes: '',
    alternativeNames: [], recommendedActs: [], relatedContentIds: [], visitingTips: [],
    openingInfo: '', accessibilityNotes: '', sourceReferences: ['editorial-review-required'],
    verificationStatus: 'needs_review', isRemote: true,
    sourceUrl: row.source_url || undefined,
    images: row.image_url ? [{ id: `${row.id}-image`, uri: row.image_url, description: row.name,
      source: { title: row.name, url: row.source_url } }] : shrinePlaceImages[row.id] ?? [],
  };
}
