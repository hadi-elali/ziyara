import { afterAll, afterEach, beforeAll, beforeEach, describe, expect, it, jest } from '@jest/globals';
import { allowScreenCaptureAsync, preventScreenCaptureAsync } from 'expo-screen-capture';
import { Switch } from 'react-native';
import { act, create, type ReactTestRenderer } from 'react-test-renderer';

import { AdminScreenCapturePanel } from '@/features/admin/AdminScreenCapturePanel';

import { ScreenCaptureProvider } from './screen-capture-context';

type QueryResult = { data: { allowed: boolean } | null; error: { message: string } | null };
const mockReadPolicy = jest.fn<() => Promise<QueryResult>>();
const mockWritePolicy = jest.fn<(allowed: boolean) => Promise<{ error: { message: string } | null }>>();
const mockFrom = jest.fn((_table: string) => ({
  select: () => ({ eq: () => ({ abortSignal: () => ({ single: mockReadPolicy }) }) }),
}));
const mockChannel = jest.fn((_topic: string) => ({
  on: jest.fn<(event: string, filter: object, callback: () => void) => unknown>().mockReturnThis(),
  subscribe: jest.fn().mockReturnThis(),
}));
const mockRpc = jest.fn((_name: string, args: { p_allowed: boolean }) => ({
  abortSignal: () => mockWritePolicy(args.p_allowed),
}));

jest.mock('@/features/auth/supabase', () => ({ supabase: {
  from: (table: string) => mockFrom(table),
  channel: (topic: string) => mockChannel(topic),
  rpc: (name: string, args: { p_allowed: boolean }) => mockRpc(name, args),
  removeChannel: jest.fn(),
} }));
jest.mock('expo-screen-capture', () => ({
  allowScreenCaptureAsync: jest.fn(async () => undefined),
  preventScreenCaptureAsync: jest.fn(async () => undefined),
}));
jest.mock('@/features/i18n/i18n', () => ({ useI18n: () => ({ t: (key: string) => key, isRTL: false }) }));
jest.mock('@/hooks/use-theme', () => ({ useTheme: () => ({ accent: '#267' }) }));
jest.mock('@/components/themed-text', () => ({ ThemedText: jest.requireActual<typeof import('react-native')>('react-native').Text }));
jest.mock('@/components/ui/card', () => ({ Card: jest.requireActual<typeof import('react-native')>('react-native').View }));
jest.mock('@/components/ui/button', () => ({ Button: () => null }));
jest.mock('@/constants/theme', () => ({ Spacing: { three: 12 } }));

const actGlobal = globalThis as typeof globalThis & { IS_REACT_ACT_ENVIRONMENT?: boolean };
const previousActEnvironment = actGlobal.IS_REACT_ACT_ENVIRONMENT;
let renderer: ReactTestRenderer | undefined;
let serverAllowed = false;

async function mount() {
  await act(async () => {
    renderer = create(
      <>
        <ScreenCaptureProvider><AdminScreenCapturePanel /></ScreenCaptureProvider>
        <ScreenCaptureProvider />
      </>,
    );
  });
}

function control() {
  return renderer!.root.findByType(Switch);
}

async function emitPolicyChange(device: number) {
  const channel = mockChannel.mock.results[device].value as ReturnType<typeof mockChannel>;
  expect(channel.on).toHaveBeenCalledWith('postgres_changes',
    { event: '*', schema: 'public', table: 'screen_capture_settings' }, expect.any(Function));
  await act(async () => { channel.on.mock.calls[0][2](); });
}

describe('global screen capture setting', () => {
  beforeAll(() => { actGlobal.IS_REACT_ACT_ENVIRONMENT = true; });
  beforeEach(() => {
    jest.clearAllMocks();
    serverAllowed = false;
    mockReadPolicy.mockImplementation(async () => ({ data: { allowed: serverAllowed }, error: null }));
    mockWritePolicy.mockImplementation(async (allowed) => {
      serverAllowed = allowed;
      return { error: null };
    });
  });
  afterEach(async () => { await act(async () => renderer?.unmount()); });
  afterAll(() => { actGlobal.IS_REACT_ACT_ENVIRONMENT = previousActEnvironment; });

  it('applies admin changes to another open app through Realtime', async () => {
    await mount();
    expect(control().props.value).toBe(false);
    expect(preventScreenCaptureAsync).toHaveBeenCalledTimes(2);
    expect(mockFrom).toHaveBeenCalledWith('screen_capture_settings');

    await act(async () => { control().props.onValueChange(true); });
    expect(mockRpc).toHaveBeenCalledWith('admin_set_screen_capture_allowed', { p_allowed: true });
    expect(control().props.value).toBe(true);
    expect(allowScreenCaptureAsync).toHaveBeenCalledTimes(1);
    await emitPolicyChange(1);
    expect(allowScreenCaptureAsync).toHaveBeenCalledTimes(2);

    await act(async () => { control().props.onValueChange(false); });
    await emitPolicyChange(1);
    expect(control().props.value).toBe(false);
    expect(preventScreenCaptureAsync).toHaveBeenCalledTimes(4);
  });

  it('retains the server value on a rejected save and prevents concurrent requests', async () => {
    await mount();
    mockWritePolicy.mockResolvedValueOnce({ error: { message: 'Admin access required.' } });

    await act(async () => {
      control().props.onValueChange(true);
      control().props.onValueChange(true);
    });
    expect(mockWritePolicy).toHaveBeenCalledTimes(1);
    expect(control().props.value).toBe(false);
    expect(allowScreenCaptureAsync).not.toHaveBeenCalled();
    expect(JSON.stringify(renderer!.toJSON())).toContain('admin.privacy.saveError');
  });

  it('restores protection when a device can no longer confirm the authorization', async () => {
    serverAllowed = true;
    await mount();
    expect(allowScreenCaptureAsync).toHaveBeenCalledTimes(2);
    const initialPreventCount = jest.mocked(preventScreenCaptureAsync).mock.calls.length;

    mockReadPolicy.mockResolvedValueOnce({ data: null, error: { message: 'offline' } });
    await emitPolicyChange(1);

    expect(preventScreenCaptureAsync).toHaveBeenCalledTimes(initialPreventCount + 1);
    expect(control().props.value).toBe(true);
  });
});
