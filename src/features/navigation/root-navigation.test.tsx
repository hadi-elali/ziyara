import { afterAll, afterEach, beforeAll, beforeEach, describe, expect, it, jest } from '@jest/globals';
import type { PropsWithChildren, ReactNode } from 'react';
import { ActivityIndicator, BackHandler, Modal, Platform, View } from 'react-native';
import { act, create, type ReactTestRenderer } from 'react-test-renderer';

import RootLayout from '@/app/_layout';
import CheckInScreen from '@/app/check-in';
import LoginScreen from '@/app/login';
import RegisterScreen from '@/app/register';
import { Card } from '@/components/ui/card';
import { Button } from '@/components/ui/button';
import type { GroupCheck } from '@/domain/database';
import { AuthFormScreen } from '@/features/auth/AuthFormScreen';
import OnboardingScreen from '@/features/onboarding/OnboardingScreen';

const mockRouter = { push: jest.fn(), back: jest.fn(), canGoBack: jest.fn(() => false), replace: jest.fn() };
let mockPathname = '/';
let mockReturnTo: string | undefined;

const mockAuth = {
  hasProfileError: false,
  isAdmin: false,
  isLoading: true,
  profileRefreshError: null,
  session: null as { user: { id: string } } | null,
};
const mockCheck = {
  activeCheck: null as GroupCheck | null,
  currentResponse: null as boolean | null,
  hasSyncError: false,
  isBlocking: false,
  isLoading: true,
  refresh: jest.fn<() => Promise<void>>(async () => undefined),
  respond: jest.fn(async (_checkId: number, _answer: boolean) => ({ error: null })),
};
const mockReaderCatalog = {
  contents: [] as { id: string; slug: string; title: string; paragraphs: unknown[] }[],
  errorKind: null as string | null,
};
jest.mock('@/features/reader/reader-catalog', () => ({
  ReaderCatalogProvider: ({ children }: PropsWithChildren) => children,
  useReaderCatalog: () => mockReaderCatalog,
}));
let mockHomeLocked = false;
let mockHasCompletedOnboarding = true;

jest.mock('@/features/home-lock/use-home-lock', () => ({ useHomeLock: () => mockHomeLocked }));
jest.mock('@/features/auth/supabase', () => ({ supabase: {} }));
jest.mock('@/features/network/use-realtime-boolean-setting', () => ({
  useRealtimeBooleanSetting: () => ({ value: false, hasError: false, refresh: jest.fn() }),
}));
jest.mock('@/features/onboarding/HomeFeatureTour', () => {
  const { View: MockView } = jest.requireActual<typeof import('react-native')>('react-native');
  return {
    HomeFeatureTour: ({ available }: { available: boolean }) => <MockView testID="home-tour-availability" accessibilityLabel={String(available)} />,
  };
});
jest.mock('expo-status-bar', () => ({ StatusBar: () => null }));

jest.mock('expo-router', () => {
  const { View: MockView } = jest.requireActual<typeof import('react-native')>('react-native');
  const MockStack = ({ children }: PropsWithChildren) => <MockView testID="stack">{children}</MockView>;
  MockStack.Screen = function MockScreen({ name, options }: {
    name: string;
    options?: { headerLeft?: () => ReactNode };
  }) {
    return <MockView accessibilityLabel={name} testID="route">{options?.headerLeft?.()}</MockView>;
  };
  MockStack.Protected = function MockProtected({ guard, children }: PropsWithChildren<{ guard: boolean }>) {
    return guard ? children : null;
  };
  return {
    DarkTheme: {}, DefaultTheme: {}, Stack: MockStack,
    Redirect: ({ href }: { href: unknown }) => (
      <MockView accessibilityLabel={JSON.stringify(href)} testID="redirect" />
    ),
    ThemeProvider: ({ children }: PropsWithChildren) => children,
    useLocalSearchParams: () => ({ returnTo: mockReturnTo }),
    useFocusEffect: (effect: () => void | (() => void)) => {
      jest.requireActual<typeof import('react')>('react').useEffect(effect, [effect]);
    },
    usePathname: () => mockPathname,
    useRouter: () => mockRouter,
  };
});
jest.mock('@/global.css', () => ({}));
jest.mock('react-native-gesture-handler', () => ({
  GestureHandlerRootView: jest.requireActual<typeof import('react-native')>('react-native').View,
}));
jest.mock('expo-splash-screen', () => ({
  preventAutoHideAsync: jest.fn(async () => undefined),
  hideAsync: jest.fn(async () => undefined),
}));
jest.mock('@/features/auth/auth-context', () => ({
  AuthProvider: ({ children }: PropsWithChildren) => children,
  useAuth: () => mockAuth,
}));
jest.mock('@/features/group-check/group-check-context', () => ({
  GroupCheckProvider: ({ children }: PropsWithChildren) => children,
  useGroupCheck: () => mockCheck,
}));
jest.mock('@/features/i18n/i18n', () => ({
  AppI18nProvider: ({ children }: PropsWithChildren) => children,
  useI18n: () => ({ loaded: true, t: (key: string) => key }),
}));
jest.mock('@/features/theme/theme-mode', () => ({
  AppThemeProvider: ({ children }: PropsWithChildren) => children,
  useThemeMode: () => ({ loaded: true, resolvedTheme: 'light' }),
}));
jest.mock('@/features/onboarding/onboarding-state', () => ({
  OnboardingProvider: ({ children }: PropsWithChildren) => children,
  useOnboarding: () => ({ hasCompletedOnboarding: mockHasCompletedOnboarding }),
}));
jest.mock('@/features/errors/AppErrorBoundary', () => ({
  AppErrorBoundary: ({ children }: PropsWithChildren) => children,
}));
jest.mock('@/features/bus-management/bus-management-context', () => ({
  BusManagementProvider: ({ children }: PropsWithChildren) => children,
}));
jest.mock('@/features/daily-program/daily-program-context', () => ({
  DailyProgramProvider: ({ children }: PropsWithChildren) => children,
}));
jest.mock('@/features/general-alarm/general-alarm-notifications-context', () => ({
  GeneralAlarmNotificationsProvider: ({ children }: PropsWithChildren) => children,
}));
jest.mock('@/features/question-round/question-round-context', () => ({
  QuestionRoundProvider: ({ children }: PropsWithChildren) => children,
}));
jest.mock('@/features/trip-guidance/trip-guidance-context', () => ({
  TripGuidanceProvider: ({ children }: PropsWithChildren) => children,
}));
jest.mock('@/features/trip-groups/trip-group-context', () => ({
  TripGroupProvider: ({ children }: PropsWithChildren) => children,
}));
jest.mock('@/features/wake-up-call/wake-up-call-context', () => ({
  WakeUpCallProvider: ({ children }: PropsWithChildren) => children,
}));
jest.mock('@/components/themed-text', () => ({ ThemedText: () => null }));
jest.mock('@/components/ui/button', () => ({ Button: () => null }));
jest.mock('@/components/ui/symbol-icon', () => ({ SymbolIcon: () => null }));
jest.mock('@/features/auth/AuthFormScreen', () => ({ AuthFormScreen: () => null }));
jest.mock('@/features/onboarding/OnboardingScreen', () => ({ __esModule: true, default: () => null }));
jest.mock('@/hooks/use-theme', () => ({
  useTheme: () => ({ accent: '#000000', background: '#ffffff' }),
}));

const actGlobal = globalThis as typeof globalThis & { IS_REACT_ACT_ENVIRONMENT?: boolean };
const originalActEnvironment = actGlobal.IS_REACT_ACT_ENVIRONMENT;
let renderer: ReactTestRenderer | null = null;
let hardwareBack: Parameters<typeof BackHandler.addEventListener>[1] | undefined;
const removeBackListener = jest.fn();
const backPressEvent = { type: 'hardwareBackPress', timeStamp: 1 };

async function renderNavigation(authScreen?: 'login' | 'register') {
  const AuthScreen = authScreen === 'register' ? RegisterScreen : authScreen === 'login' ? LoginScreen : null;
  const content = <><RootLayout />{AuthScreen ? <AuthScreen /> : null}</>;
  await act(async () => {
    if (renderer) renderer.update(content);
    else renderer = create(content);
  });
  if (!renderer) throw new Error('Navigation wurde nicht gerendert.');
  return (renderer as ReactTestRenderer).root.findAllByType(View)
    .filter((node) => node.props.testID === 'route')
    .map((node) => node.props.accessibilityLabel as string);
}

describe('root startup route guards', () => {
  beforeAll(() => { actGlobal.IS_REACT_ACT_ENVIRONMENT = true; });
  beforeEach(() => {
    jest.clearAllMocks();
    mockPathname = '/';
    mockReturnTo = undefined;
    mockRouter.canGoBack.mockReturnValue(false);
    hardwareBack = undefined;
    jest.replaceProperty(Platform, 'OS', 'android');
    jest.spyOn(BackHandler, 'addEventListener').mockImplementation((_event, handler) => {
      hardwareBack = handler;
      return { remove: removeBackListener };
    });
    mockReaderCatalog.contents = [];
    mockReaderCatalog.errorKind = null;
    mockHomeLocked = false;
    mockHasCompletedOnboarding = true;
    Object.assign(mockAuth, { hasProfileError: false, isAdmin: false, isLoading: true, session: { user: { id: 'restored-user' } } });
    Object.assign(mockCheck, { activeCheck: null, currentResponse: null, hasSyncError: false, isBlocking: false, isLoading: false });
    mockCheck.refresh.mockImplementation(async () => undefined);
    mockCheck.respond.mockResolvedValue({ error: null });
  });
  afterEach(async () => {
    await act(async () => renderer?.unmount());
    renderer = null;
    jest.restoreAllMocks();
  });
  afterAll(() => { actGlobal.IS_REACT_ACT_ENVIRONMENT = originalActEnvironment; });

  it('prüft eine gespeicherte Sitzung und hält Home und Pflichtabfrage bis nach dem Intro verborgen', async () => {
    mockHasCompletedOnboarding = false;
    expect((await renderNavigation())[0]).toBe('startup');

    Object.assign(mockAuth, { isLoading: false, session: { user: { id: 'restored-user' } } });
    Object.assign(mockCheck, { isLoading: false, isBlocking: true });
    let routes = await renderNavigation();
    expect(routes[0]).toBe('onboarding');
    expect(routes).not.toContain('(tabs)');
    expect(routes).not.toContain('check-in');
    expect(routes).not.toContain('admin');

    mockHasCompletedOnboarding = true;
    routes = await renderNavigation();
    expect(routes[0]).toBe('check-in');
    expect(routes).not.toContain('onboarding');
  });

  it.each([false, true])('zeigt angemeldeten Benutzern und Admins das Intro (Admin: %s)', async (isAdmin) => {
    mockHasCompletedOnboarding = false;
    Object.assign(mockAuth, {
      isAdmin, isLoading: false, session: { user: { id: isAdmin ? 'admin' : 'user' } },
    });
    expect((await renderNavigation())[0]).toBe('onboarding');

    mockHasCompletedOnboarding = true;
    const routes = await renderNavigation();
    expect(routes[0]).toBe('(tabs)');
    expect(routes).not.toContain('onboarding');
  });

  it('führt einen direkten Notfalleinstieg ohne vorheriges Intro beim Zurückgehen zum Intro', async () => {
    mockHasCompletedOnboarding = false;
    mockPathname = '/emergency';
    mockAuth.isLoading = false;
    const routes = await renderNavigation();
    expect(routes).toContain('emergency');
    expect(hardwareBack?.(backPressEvent)).toBe(true);
    expect(mockRouter.replace).toHaveBeenCalledWith('/onboarding');
  });

  it.each([false, true])('wartet beim Kaltstart auf die Abfrage und öffnet ohne Blockade Home (Admin: %s)', async (isAdmin) => {
    mockAuth.isAdmin = isAdmin;
    mockCheck.isLoading = true;
    let routes = await renderNavigation();
    expect(routes[0]).toBe('startup');
    expect(routes).not.toContain('check-in');
    expect(routes).not.toContain('(tabs)');
    expect(routes).not.toContain('emergency-dashboard');

    Object.assign(mockAuth, { isLoading: false, session: { user: { id: 'restored-user' } } });
    mockCheck.isBlocking = true;
    routes = await renderNavigation();
    expect(routes[0]).toBe('startup');
    expect(routes).not.toContain('check-in');

    Object.assign(mockCheck, { isLoading: false, isBlocking: false });
    routes = await renderNavigation();
    expect(routes[0]).toBe('(tabs)');
    expect(routes).toContain('biography/[slug]');
    expect(routes).not.toContain('startup');
  });

  it.each([false, true])('wählt bei einer Blockade direkt die Statusabfrage (Admin: %s)', async (isAdmin) => {
    Object.assign(mockAuth, { isAdmin, isLoading: false, session: { user: { id: 'restored-user' } } });
    Object.assign(mockCheck, { isLoading: false, isBlocking: true });
    const routes = await renderNavigation();
    expect(routes[0]).toBe('check-in');
    expect(routes).not.toContain('admin');
    expect(routes).not.toContain('admin/[section]');
    expect(routes).not.toContain('biography/[slug]');
    expect(routes).toContain('emergency');
    expect(routes).toContain('emergency-dashboard');
  });

  it('lässt Profilfehler nicht endlos im Startzustand warten', async () => {
    Object.assign(mockAuth, { isLoading: false, hasProfileError: true, session: { user: { id: 'restored-user' } } });
    expect((await renderNavigation())[0]).toBe('check-in');
  });

  it('öffnet beim Offline-Kaltstart gespeicherte Texte mit bestehender Sitzung', async () => {
    mockHasCompletedOnboarding = false;
    Object.assign(mockAuth, { isLoading: false, hasProfileError: true });
    mockReaderCatalog.contents = [{ id: 'offline', slug: 'offline', title: 'Offline sample', paragraphs: [{}] }];
    mockReaderCatalog.errorKind = 'offline';
    const routes = await renderNavigation();
    expect(routes[0]).toBe('check-in');
    expect(routes).toContain('reader/[slug]');
    expect(routes).not.toContain('(tabs)');
    await act(async () => { renderer!.update(<CheckInScreen />); });
    const button = renderer!.root.findAllByType(Button).find((item) => item.props.label === 'reader.savedTexts');
    expect(button).toBeDefined();
    await act(async () => button!.props.onPress());
    const card = renderer!.root.findByType(Card);
    await act(async () => card.props.onPress?.());
    expect(mockRouter.push).toHaveBeenCalledWith('/reader/offline');
    mockCheck.activeCheck = { id: 1 } as GroupCheck;
    expect(await renderNavigation()).not.toContain('reader/[slug]');
    mockAuth.session = null;
    expect(await renderNavigation()).not.toContain('reader/[slug]');
  });

  it('wartet beim Admin-Push-Einstieg mit leerem Cache auf die aktuelle Abfrage und kehrt nach der Antwort zurück', async () => {
    Object.assign(mockAuth, { isAdmin: true, isLoading: false });
    mockReturnTo = '/admin/status';
    let finishRefresh!: () => void;
    mockCheck.refresh.mockImplementation(() => new Promise<void>((resolve) => { finishRefresh = resolve; }));
    await act(async () => { renderer = create(<CheckInScreen />); });
    expect(mockCheck.refresh).toHaveBeenCalledTimes(1);
    expect(renderer!.root.findAllByProps({ testID: 'redirect' })).toHaveLength(0);
    expect(renderer!.root.findAllByType(ActivityIndicator)).toHaveLength(1);

    mockCheck.activeCheck = {
      id: 12, question: 'Sind alle da?', created_by_profile_id: 1,
      created_at: '2026-11-11T10:00:00Z', closed_at: null,
    };
    await act(async () => {
      finishRefresh();
      renderer!.update(<CheckInScreen />);
    });
    const answers = renderer!.root.findAll((node) =>
      node.props.label === 'groupCheck.yes' || node.props.label === 'groupCheck.no');
    expect(answers).toHaveLength(2);
    await act(async () => { answers[0].props.onPress(); });
    expect(mockCheck.respond).toHaveBeenCalledWith(12, true);
    expect(mockRouter.replace).toHaveBeenCalledWith('/admin/status');
  });

  it('kehrt nach einem Push für eine beendete Abfrage erst nach dem Abgleich zur App zurück', async () => {
    Object.assign(mockAuth, { isAdmin: true, isLoading: false });
    await act(async () => { renderer = create(<CheckInScreen />); });
    expect(mockCheck.refresh).toHaveBeenCalledTimes(1);
    expect(renderer!.root.findByProps({ testID: 'redirect' }).props.accessibilityLabel).toBe(JSON.stringify('/'));
  });

  it.each(['/', '/map', '/onboarding', '/city/najaf', '/reader/example', '/disclaimer', '/admin', '/emergency', '/emergency-dashboard', '/_sitemap', '/unknown-link'])(
    'zeigt abgemeldeten Benutzern bei %s zuerst das Intro und danach den Anmeldeablauf', async (pathname) => {
    mockPathname = pathname;
    mockHasCompletedOnboarding = false;
    mockAuth.session = null;
    mockAuth.isLoading = false;
    const authRoutes = ['login', 'register', 'forgot-password', 'reset-password'];
    expect(await renderNavigation()).toEqual(['onboarding', ...authRoutes]);

    mockHasCompletedOnboarding = true;
    expect(await renderNavigation()).toEqual(authRoutes);
  });

  it('entfernt nach einer Kontolöschung alle Inhalte und Einführungen sofort aus dem Navigator', async () => {
    mockAuth.isLoading = false;
    mockCheck.isLoading = false;
    expect(await renderNavigation()).toContain('(tabs)');
    mockAuth.session = null;
    expect(await renderNavigation()).toEqual(['login', 'register', 'forgot-password', 'reset-password']);
  });

  it.each(['login', 'register'] as const)('zeigt das Intro vor dem Formular für %s und spielt es nach der Anmeldung nicht erneut', async (authScreen) => {
    jest.replaceProperty(Platform, 'OS', authScreen === 'register' ? 'ios' : 'android');
    mockPathname = `/${authScreen}`;
    mockHasCompletedOnboarding = false;
    Object.assign(mockAuth, { isLoading: false, session: null });
    await renderNavigation(authScreen);
    expect(renderer!.root.findAllByType(OnboardingScreen)).toHaveLength(1);
    expect(renderer!.root.findAllByType(AuthFormScreen)).toHaveLength(0);

    mockHasCompletedOnboarding = true;
    await renderNavigation(authScreen);
    expect(renderer!.root.findAllByType(OnboardingScreen)).toHaveLength(0);
    expect(renderer!.root.findAllByType(AuthFormScreen)).toHaveLength(1);
    expect(renderer!.root.findByType(AuthFormScreen).props.mode).toBe(authScreen);

    Object.assign(mockAuth, { isLoading: true, session: { user: { id: 'first-login' } } });
    await renderNavigation(authScreen);
    expect(renderer!.root.findAllByProps({ testID: 'redirect' })).toHaveLength(0);
    expect(renderer!.root.findAllByType(ActivityIndicator)).toHaveLength(1);

    mockAuth.isLoading = false;
    const routes = await renderNavigation(authScreen);
    expect(routes).not.toContain('onboarding');
    expect(routes).toContain('(tabs)');
    expect(renderer!.root.findByProps({ testID: 'redirect' }).props.accessibilityLabel).toBe(JSON.stringify('/'));
  });

  it.each(['login', 'register'] as const)('zeigt über %s zuerst das Intro, auch wenn die Pflichtabfrage noch lädt oder Home blockiert', async (authScreen) => {
    mockPathname = `/${authScreen}`;
    mockReturnTo = '/bus';
    mockHasCompletedOnboarding = false;
    mockAuth.isLoading = false;
    Object.assign(mockCheck, { isLoading: true, isBlocking: true });
    let routes = await renderNavigation(authScreen);
    expect(routes).toContain('onboarding');
    expect(routes).not.toContain('check-in');
    expect(renderer!.root.findByProps({ testID: 'redirect' }).props.accessibilityLabel).toBe(JSON.stringify('/onboarding'));

    mockCheck.isLoading = false;
    routes = await renderNavigation(authScreen);
    expect(routes).not.toContain('check-in');
    expect(renderer!.root.findByProps({ testID: 'redirect' }).props.accessibilityLabel).toBe(JSON.stringify('/onboarding'));

    mockHasCompletedOnboarding = true;
    routes = await renderNavigation(authScreen);
    expect(routes).toContain('check-in');
    expect(renderer!.root.findByProps({ testID: 'redirect' }).props.accessibilityLabel).toBe(
      JSON.stringify({ pathname: '/check-in', params: { returnTo: '/bus' } }),
    );
  });

  it.each(['login', 'register'] as const)('hält über %s Profilfehler und Notfallziele auch vor dem ersten Intro erreichbar', async (authScreen) => {
    mockPathname = `/${authScreen}`;
    mockHasCompletedOnboarding = false;
    mockReturnTo = '/emergency';
    mockAuth.isLoading = false;
    mockCheck.isLoading = true;
    let routes = await renderNavigation(authScreen);
    expect(routes).toContain('emergency');
    expect(renderer!.root.findByProps({ testID: 'redirect' }).props.accessibilityLabel).toBe(JSON.stringify('/emergency'));

    mockAuth.hasProfileError = true;
    routes = await renderNavigation(authScreen);
    expect(routes).toContain('check-in');
    expect(routes).not.toContain('onboarding');
    expect(renderer!.root.findByProps({ testID: 'redirect' }).props.accessibilityLabel).toBe(
      JSON.stringify({ pathname: '/check-in', params: { returnTo: '/emergency' } }),
    );
  });

  it('wartet nach Registrierung auf Profil und Gruppencheck, bevor es zum freigegebenen Home weiterleitet', async () => {
    jest.replaceProperty(Platform, 'OS', 'ios');
    mockPathname = '/register';
    mockAuth.session = null;
    mockCheck.isLoading = true;
    mockAuth.isLoading = false;
    await renderNavigation('register');
    expect(renderer!.root.findAllByType(AuthFormScreen)).toHaveLength(1);
    expect(renderer!.root.findAllByProps({ testID: 'redirect' })).toHaveLength(0);

    Object.assign(mockAuth, { isLoading: true, session: { user: { id: 'new-user' } } });
    let routes = await renderNavigation('register');
    expect(routes).not.toContain('(tabs)');
    expect(renderer!.root.findAllByProps({ testID: 'redirect' })).toHaveLength(0);
    expect(renderer!.root.findAllByType(ActivityIndicator)).toHaveLength(1);

    mockAuth.isLoading = false;
    routes = await renderNavigation('register');
    expect(routes).not.toContain('(tabs)');
    expect(renderer!.root.findAllByProps({ testID: 'redirect' })).toHaveLength(0);
    expect(renderer!.root.findAllByType(ActivityIndicator)).toHaveLength(1);

    mockCheck.isLoading = false;
    routes = await renderNavigation('register');
    expect(routes).toContain('(tabs)');
    expect(renderer!.root.findAllByType(ActivityIndicator)).toHaveLength(0);
    expect(renderer!.root.findByProps({ testID: 'redirect' }).props.accessibilityLabel).toBe(JSON.stringify('/'));
  });

  it('öffnet nach Registrierung bei Profilfehlern den wiederholbaren Check-in statt einer gesperrten Route', async () => {
    mockPathname = '/register';
    mockReturnTo = '/bus';
    Object.assign(mockAuth, { hasProfileError: true, isLoading: false, session: { user: { id: 'new-user' } } });
    const routes = await renderNavigation('register');

    expect(routes[0]).toBe('check-in');
    expect(routes).not.toContain('bus');
    expect(renderer!.root.findByProps({ testID: 'redirect' }).props.accessibilityLabel).toBe(
      JSON.stringify({ pathname: '/check-in', params: { returnTo: '/bus' } }),
    );
  });

  it('erhält das Rücksprungziel nach Registrierung bei einer verpflichtenden Statusabfrage', async () => {
    mockPathname = '/register';
    mockReturnTo = '/bus';
    Object.assign(mockAuth, { isLoading: false, session: { user: { id: 'new-user' } } });
    Object.assign(mockCheck, { isBlocking: true, isLoading: false });
    const routes = await renderNavigation('register');

    expect(routes[0]).toBe('check-in');
    expect(renderer!.root.findByProps({ testID: 'redirect' }).props.accessibilityLabel).toBe(
      JSON.stringify({ pathname: '/check-in', params: { returnTo: '/bus' } }),
    );
  });

  it('wartet nach Registrierung beim Notfallrücksprung auf das Profil und erhält den direkten Notfallzugang', async () => {
    mockPathname = '/register';
    mockReturnTo = '/emergency';
    Object.assign(mockAuth, { isLoading: true, session: { user: { id: 'new-user' } } });
    await renderNavigation('register');
    expect(renderer!.root.findAllByProps({ testID: 'redirect' })).toHaveLength(0);

    mockAuth.isLoading = false;
    const routes = await renderNavigation('register');
    expect(routes).toContain('emergency');
    expect(renderer!.root.findByProps({ testID: 'redirect' }).props.accessibilityLabel).toBe(JSON.stringify('/emergency'));
  });

  it('verdeckt den bereiten Homebildschirm bei lock true und gibt ihn bei false wieder frei', async () => {
    mockAuth.isLoading = false;
    mockHomeLocked = true;
    await renderNavigation();
    expect(renderer?.root.findAllByType(Modal)).toHaveLength(1);

    mockReaderCatalog.contents = [];
    mockReaderCatalog.errorKind = null;
    mockHomeLocked = false;
    await renderNavigation();
    expect(renderer?.root.findAllByType(Modal)).toHaveLength(0);
  });

  it('bietet die Funktionseinführung erst auf dem freigegebenen Homebildschirm an', async () => {
    const available = () => renderer!.root.findByProps({ testID: 'home-tour-availability' }).props.accessibilityLabel === 'true';
    await renderNavigation();
    expect(available()).toBe(false);
    mockAuth.isLoading = false;
    await renderNavigation();
    expect(available()).toBe(true);
    for (const pathname of ['/emergency', '/check-in', '/settings', '/map']) {
      mockPathname = pathname;
      await renderNavigation();
      expect(available()).toBe(false);
    }
    mockPathname = '/';
    mockHomeLocked = true;
    await renderNavigation();
    expect(available()).toBe(false);
    mockReaderCatalog.contents = [];
    mockReaderCatalog.errorKind = null;
    mockHomeLocked = false;
    mockHasCompletedOnboarding = false;
    await renderNavigation();
    expect(available()).toBe(false);
  });

  it.each(['/emergency', '/emergency-dashboard'])(
    'bietet nach direktem Push-Einstieg in %s einen Zurück-Knopf zu Home',
    async (pathname) => {
      mockPathname = pathname;
      mockAuth.isLoading = false;
      await renderNavigation();

      const route = renderer!.root.findByProps({ accessibilityLabel: pathname.slice(1) });
      const button = route.findByType(Button);
      expect(button.props.label).toBe('common.back');
      await act(async () => { button.props.onPress(); });
      expect(mockRouter.replace).toHaveBeenCalledWith('/');
      expect(mockRouter.back).not.toHaveBeenCalled();
    },
  );

  it('verwendet beim Zurück-Knopf einen vorhandenen Navigationsverlauf', async () => {
    mockPathname = '/emergency-dashboard';
    mockAuth.isLoading = false;
    mockRouter.canGoBack.mockReturnValue(true);
    await renderNavigation();

    const route = renderer!.root.findByProps({ accessibilityLabel: 'emergency-dashboard' });
    await act(async () => { route.findByType(Button).props.onPress(); });
    expect(mockRouter.back).toHaveBeenCalledTimes(1);
    expect(mockRouter.replace).not.toHaveBeenCalled();
  });

  it.each(['/emergency', '/emergency-dashboard'])(
    'fängt Android-Zurück ohne Verlauf auf %s ab und öffnet Home',
    async (pathname) => {
      mockPathname = pathname;
      mockAuth.isLoading = false;
      await renderNavigation();

      expect(hardwareBack?.(backPressEvent)).toBe(true);
      expect(mockRouter.replace).toHaveBeenCalledWith('/');
    },
  );

  it('überlässt Android-Zurück mit Verlauf dem Navigator', async () => {
    mockPathname = '/emergency-dashboard';
    mockAuth.isLoading = false;
    mockRouter.canGoBack.mockReturnValue(true);
    await renderNavigation();

    expect(hardwareBack?.(backPressEvent)).toBe(false);
    expect(mockRouter.replace).not.toHaveBeenCalled();
    expect(mockRouter.back).not.toHaveBeenCalled();
  });

  it('führt nach Kaltstart und einer tatsächlichen Pflichtabfrage zur Statusseite zurück', async () => {
    mockPathname = '/emergency-dashboard';
    Object.assign(mockAuth, { isLoading: false, session: { user: { id: 'restored-user' } } });
    await renderNavigation();
    // Startup is removed while the notification target remains as the only screen.
    Object.assign(mockCheck, { isLoading: false, isBlocking: true });
    await renderNavigation();

    expect(hardwareBack?.(backPressEvent)).toBe(true);
    expect(mockRouter.replace).toHaveBeenCalledWith('/check-in');
  });

  it('wartet beim Rückweg auf eine noch ladende Startprüfung', async () => {
    mockPathname = '/emergency-dashboard';
    await renderNavigation();

    expect(hardwareBack?.(backPressEvent)).toBe(true);
    expect(mockRouter.replace).toHaveBeenCalledWith('/startup');
  });

  it('entfernt die Android-Sonderbehandlung beim Verlassen der Notfallseite', async () => {
    mockPathname = '/emergency-dashboard';
    mockAuth.isLoading = false;
    await renderNavigation();
    expect(BackHandler.addEventListener).toHaveBeenCalledTimes(1);

    mockPathname = '/settings';
    await renderNavigation();
    expect(removeBackListener).toHaveBeenCalledTimes(1);
    expect(BackHandler.addEventListener).toHaveBeenCalledTimes(1);
  });

  it.each(['ios', 'web'] as const)('registriert auf %s keinen Android-Handler', async (platform) => {
    jest.replaceProperty(Platform, 'OS', platform);
    mockPathname = '/emergency-dashboard';
    mockAuth.isLoading = false;
    await renderNavigation();

    expect(BackHandler.addEventListener).not.toHaveBeenCalled();
  });
});
