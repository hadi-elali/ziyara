import { afterEach, beforeAll, beforeEach, expect, it, jest } from '@jest/globals';
import AsyncStorage from '@react-native-async-storage/async-storage';
import { useEffect } from 'react';
import { act, create, type ReactTestRenderer } from 'react-test-renderer';
import { allPlaces } from '@/data/places';
import type { ShrinePlaceRecord } from '@/domain/database';
import { createShrine, usePlaceCatalog } from './place-catalog';
import { newShrineDraft } from './shrine-data';

type Reply = { data: ShrinePlaceRecord[] | null; error: Error | null };
const mockRead = jest.fn<() => Promise<Reply>>();
const mockRpc = jest.fn<(...args: unknown[]) => Promise<{ data: ShrinePlaceRecord | null; error: Error | null }>>();
jest.mock('@/features/auth/supabase', () => ({ supabase: {
  from: () => {
    const query = { select: () => query, order: () => query, range: () => query, abortSignal: () => mockRead() };
    return query;
  },
  rpc: (...args: unknown[]) => mockRpc(...args),
} }));
jest.mock('expo-router', () => ({ useFocusEffect: (callback: () => () => void) => {
  const { useEffect } = jest.requireActual<typeof import('react')>('react');
  useEffect(callback, [callback]);
} }));
const row: ShrinePlaceRecord = {
  id: 'custom-test-12345678', slug: 'schrein-custom-test-12345678', name: 'Synthetic shrine', city: 'Teststadt',
  province: '', description: '', latitude: 32.5, longitude: 44, source_url: '', image_url: '',
  verification_status: 'needs_review', created_at: '2026-11-13',
};
let latest: ReturnType<typeof usePlaceCatalog>;
let renderer: ReactTestRenderer | undefined;
function Harness() {
  const value = usePlaceCatalog();
  useEffect(() => { latest = value; }, [value]);
  return null;
}
beforeAll(() => { (globalThis as { IS_REACT_ACT_ENVIRONMENT?: boolean }).IS_REACT_ACT_ENVIRONMENT = true; });
beforeEach(() => { jest.clearAllMocks(); mockRead.mockResolvedValue({ data: [], error: null }); });
afterEach(async () => { await act(async () => { renderer?.unmount(); }); });

it('preserves bundled places while loading, caches additions, and keeps them after an offline remount', async () => {
  mockRead.mockResolvedValue({ data: [row], error: null });
  await act(async () => { renderer = create(<Harness />); });
  expect(latest.places).toHaveLength(allPlaces.length + 1);
  expect(AsyncStorage.setItem).toHaveBeenCalledWith('ziyara.shrine-places.v1', JSON.stringify([row]));
  await act(async () => { renderer?.unmount(); });
  mockRead.mockResolvedValue({ data: null, error: new Error('Offline fixture') });
  await act(async () => { renderer = create(<Harness />); });
  expect(latest.places.some((place) => place.id === row.id)).toBe(true);
  expect(latest.error).toBe('Offline fixture');
});

it('does not let an older list response erase a shrine just created by the admin', async () => {
  await act(async () => { renderer = create(<Harness />); });
  let finish!: (reply: Reply) => void;
  mockRead.mockImplementationOnce(() => new Promise((resolve) => { finish = resolve; }));
  let pending!: Promise<void>;
  await act(async () => { pending = latest.refresh(); });
  await act(async () => { latest.addShrine(row); });
  await act(async () => { finish({ data: [], error: null }); await pending; });
  expect(latest.places.some((place) => place.id === row.id)).toBe(true);
});

it('validates paginated reads and keeps the cache if a later page fails', async () => {
  await act(async () => { renderer = create(<Harness />); });
  await act(async () => { latest.addShrine(row); });
  const page = Array.from({ length: 200 }, (_, index) => ({ ...row,
    id: `custom-page-${index.toString().padStart(8, '0')}`, slug: `schrein-custom-page-${index.toString().padStart(8, '0')}`,
  }));
  mockRead.mockResolvedValueOnce({ data: page, error: null }).mockResolvedValueOnce({ data: null, error: new Error('Page failed') });
  await act(async () => { await latest.refresh(); });
  expect(mockRead).toHaveBeenCalledTimes(3);
  expect(latest.places.some((place) => place.id === row.id)).toBe(true);
  expect(latest.error).toBe('Page failed');
});

it('retains the request ID on retries and normalizes decimal commas before calling the admin RPC', async () => {
  const draft = { ...newShrineDraft(), name: ' Test ', city: ' Teststadt ', latitude: '32,5', longitude: '44' };
  mockRpc.mockResolvedValueOnce({ data: null, error: new Error('Network fixture') }).mockResolvedValueOnce({ data: row, error: null });
  await expect(createShrine(draft)).rejects.toThrow('Network fixture');
  await createShrine(draft);
  expect(mockRpc.mock.calls[0]).toEqual(mockRpc.mock.calls[1]);
  expect(mockRpc).toHaveBeenLastCalledWith('admin_create_shrine', { p_entry: expect.objectContaining({
    id: draft.id, name: 'Test', city: 'Teststadt', latitude: 32.5, longitude: 44,
  }) });
});
