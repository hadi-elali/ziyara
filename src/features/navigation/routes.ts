import type { Href } from 'expo-router';

import { adminSections, type AdminSection } from '@/features/admin/admin-sections';

export const protectedRoutePaths = [
  '/account',
  '/alarm',
  '/admin',
  ...adminSections.map((section) => `/admin/${section}` as const),
  '/bus',
  '/emergency',
  '/emergency-dashboard',
  '/group',
  '/program',
  '/check-in',
  '/question-round',
  '/question-round-management',
] as const;

export type ProtectedRoutePath = (typeof protectedRoutePaths)[number];

export function bypassesGroupCheck(route: ProtectedRoutePath | '/') {
  return route === '/emergency' || route === '/emergency-dashboard';
}

function routeSegment(value: string) {
  return encodeURIComponent(value);
}

export function singleRouteParam(value?: string | string[]) {
  return Array.isArray(value) ? value[0] : value;
}

export function adminSectionRoute(section: AdminSection): Href & ProtectedRoutePath {
  return `/admin/${section}` as Href & ProtectedRoutePath;
}

export function adminReaderEditRoute(contentId: string, blockNumber?: number): Href {
  return {
    pathname: '/admin/[section]',
    params: { section: 'content', contentId, ...(blockNumber === undefined ? {} : { block: String(blockNumber) }) },
  };
}

export function cityRoute(city: string): Href {
  return `/city/${routeSegment(city)}` as Href;
}

export function placeRoute(slug: string): Href {
  return `/place/${routeSegment(slug)}` as Href;
}

export function biographyRoute(slug: string): Href {
  return `/biography/${routeSegment(slug)}` as Href;
}

export function readerRoute(slug: string): Href {
  return `/reader/${routeSegment(slug)}` as Href;
}

export function getProtectedReturnRoute(value?: string | string[]): ProtectedRoutePath | '/' {
  const route = singleRouteParam(value);

  return protectedRoutePaths.find((candidate) => candidate === route) ?? '/';
}

export function loginRoute(returnTo?: ProtectedRoutePath): Href {
  return returnTo
    ? ({ pathname: '/login', params: { returnTo } } as Href)
    : ('/login' as Href);
}

export function registerRoute(returnTo?: ProtectedRoutePath): Href {
  return returnTo
    ? ({ pathname: '/register', params: { returnTo } } as Href)
    : ('/register' as Href);
}

export function forgotPasswordRoute(): Href {
  return '/forgot-password' as Href;
}

export function resetPasswordRoute(): Href {
  return '/reset-password' as Href;
}

export function onboardingRoute(): Href {
  return '/onboarding' as Href;
}

export function busRoute(): Href & ProtectedRoutePath {
  return '/bus' as Href & ProtectedRoutePath;
}

export function emergencyRoute(): Href & ProtectedRoutePath {
  return '/emergency' as Href & ProtectedRoutePath;
}

export function emergencyDashboardRoute(): Href & ProtectedRoutePath {
  return '/emergency-dashboard' as Href & ProtectedRoutePath;
}

export function groupRoute(): Href & ProtectedRoutePath {
  return '/group' as Href & ProtectedRoutePath;
}

export function dailyProgramRoute(): Href & ProtectedRoutePath {
  return '/program' as Href & ProtectedRoutePath;
}

export function checkInRoute(returnTo: ProtectedRoutePath | '/' = '/'): Href {
  return returnTo === '/'
    ? ('/check-in' as Href)
    : ({ pathname: '/check-in', params: { returnTo } } as Href);
}

export function alarmRoute(): Href & ProtectedRoutePath {
  return '/alarm' as Href & ProtectedRoutePath;
}

export function questionRoundManagementRoute(): Href & ProtectedRoutePath {
  return '/question-round-management' as Href & ProtectedRoutePath;
}
