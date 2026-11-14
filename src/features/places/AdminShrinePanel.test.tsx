import { afterEach, beforeAll, beforeEach, expect, it, jest } from '@jest/globals';
import { TextInput } from 'react-native';
import { act, create, type ReactTestRenderer } from 'react-test-renderer';
import { Button } from '@/components/ui/button';
import type { ShrinePlaceRecord } from '@/domain/database';
import { AdminShrinePanel } from './AdminShrinePanel';
import type { ShrineDraft } from './shrine-data';

const row: ShrinePlaceRecord = {
  id: 'custom-test-12345678', slug: 'schrein-custom-test-12345678', name: 'Synthetic shrine', city: 'Teststadt',
  province: '', description: '', latitude: 32.5, longitude: 44, source_url: '', image_url: '',
  verification_status: 'needs_review', created_at: '2026-11-13',
};
const mockSave = jest.fn<(draft: ShrineDraft) => Promise<ShrinePlaceRecord>>();
const mockAdd = jest.fn();
const mockPush = jest.fn();
let mockRole = 'admin';
jest.mock('./place-catalog', () => ({ createShrine: (draft: ShrineDraft) => mockSave(draft), usePlaceCatalog: () => ({
  places: [], error: null, isLoading: false, addShrine: mockAdd, refresh: jest.fn(),
}) }));
jest.mock('expo-router', () => ({ router: { push: (...args: unknown[]) => mockPush(...args) } }));
jest.mock('@/features/auth/auth-context', () => ({ useAuth: () => ({ profile: { role: mockRole } }) }));
jest.mock('@/features/i18n/i18n', () => ({ useI18n: () => ({ language: 'de', isRTL: false, t: (key: string) => key }) }));
jest.mock('@/hooks/use-theme', () => ({ useTheme: () => ({ text: '#111', textSecondary: '#555', surface: '#fff', border: '#777', accent: '#176' }) }));
jest.mock('@/constants/theme', () => ({ Fonts: { mono: 'monospace' }, Spacing: { half: 2, one: 4, two: 8, three: 16, four: 24 } }));
jest.mock('@/components/ui/screen', () => ({ Screen: ({ children }: { children: React.ReactNode }) => children }));
jest.mock('@/components/ui/button', () => ({ Button: () => null }));

let renderer: ReactTestRenderer;
beforeAll(() => { (globalThis as { IS_REACT_ACT_ENVIRONMENT?: boolean }).IS_REACT_ACT_ENVIRONMENT = true; });
beforeEach(() => { jest.clearAllMocks(); mockRole = 'admin'; mockSave.mockResolvedValue(row); });
afterEach(async () => { await act(async () => renderer?.unmount()); });
const button = (label: string) => renderer.root.findAllByType(Button).find((node) => node.props.label === label)!;
const input = (label: string) => renderer.root.findAllByType(TextInput).find((node) => node.props.accessibilityLabel === label)!;
const change = async (label: string, value: string) => { await act(async () => input(label).props.onChangeText(value)); };
async function fill() {
  await act(async () => { renderer = create(<AdminShrinePanel />); });
  await change('shrines.name', 'Synthetic shrine'); await change('shrines.city', 'Teststadt');
  await change('shrines.latitude', '32,5'); await change('shrines.longitude', '44');
}

it('shows field validation and keeps the form without sending an invalid request', async () => {
  await act(async () => { renderer = create(<AdminShrinePanel />); });
  await act(async () => button('shrines.save').props.onPress());
  expect(mockSave).not.toHaveBeenCalled();
  expect(JSON.stringify(renderer.toJSON())).toContain('shrines.invalidName');
});

it('keeps edits and the same request identity after errors, then resets only after a successful save', async () => {
  await fill(); mockSave.mockRejectedValueOnce(new Error('Synthetic failure'));
  await act(async () => button('shrines.save').props.onPress());
  expect(input('shrines.name').props.value).toBe('Synthetic shrine');
  expect(mockAdd).not.toHaveBeenCalled();
  await act(async () => button('shrines.save').props.onPress());
  expect(mockSave.mock.calls[0][0].id).toBe(mockSave.mock.calls[1][0].id);
  expect(mockAdd).toHaveBeenCalledWith(row);
  expect(input('shrines.name').props.value).toBe('');
  await act(async () => button('shrines.open').props.onPress());
  expect(mockPush).toHaveBeenCalledWith(`/place/${row.slug}`);
});

it('locks concurrent submissions while saving', async () => {
  await fill();
  let finish!: (value: ShrinePlaceRecord) => void;
  mockSave.mockImplementationOnce(() => new Promise((resolve) => { finish = resolve; }));
  await act(async () => { button('shrines.save').props.onPress(); button('shrines.save').props.onPress(); });
  expect(mockSave).toHaveBeenCalledTimes(1);
  expect(input('shrines.name').props.editable).toBe(false);
  await act(async () => finish(row));
});

it('does not render the editor for a non-admin account', async () => {
  mockRole = 'user';
  await act(async () => { renderer = create(<AdminShrinePanel />); });
  expect(renderer.toJSON()).toBeNull();
});
