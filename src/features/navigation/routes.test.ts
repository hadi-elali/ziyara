import { describe, expect, it } from '@jest/globals';

import {
  canAccessNonBlockingRoutes,
  getLoginScreenDecision,
  getProtectedRouteDecision,
} from '@/features/auth/protected-route-policy';
import {
  adminSectionRoute,
  busRoute,
  bypassesGroupCheck,
  dailyProgramRoute,
  getProtectedReturnRoute,
  groupRoute,
  loginRoute,
  onboardingRoute,
  protectedRoutePaths,
  questionRoundManagementRoute,
} from '@/features/navigation/routes';

describe('protected navigation', () => {
  it('leitet Gäste geschützter Screens gezielt zum Login', () => {
    expect(
      getProtectedRouteDecision({
        admin: false,
        hasSession: false,
        isAdmin: false,
        isLoading: false,
      }),
    ).toBe('login');
    expect(loginRoute('/account')).toEqual({
      params: { returnTo: '/account' },
      pathname: '/login',
    });
  });

  it('erlaubt geschützte Inhalte nur mit passender Session und Rolle', () => {
    expect(
      getProtectedRouteDecision({
        admin: false,
        hasSession: true,
        isAdmin: false,
        isLoading: false,
      }),
    ).toBe('allow');
    expect(
      getProtectedRouteDecision({
        admin: true,
        hasSession: true,
        isAdmin: false,
        isLoading: false,
      }),
    ).toBe('unauthorized');
  });

  it('akzeptiert nur bekannte interne Rücksprungziele', () => {
    for (const route of protectedRoutePaths) {
      expect(getProtectedReturnRoute(route)).toBe(route);
    }

    expect(getProtectedReturnRoute('https://example.com')).toBe('/');
    expect(getProtectedReturnRoute('//example.com')).toBe('/');
    expect(adminSectionRoute('users')).toBe('/admin/users');
    expect(adminSectionRoute('shrines')).toBe('/admin/shrines');
    expect(getProtectedReturnRoute('/admin/shrines')).toBe('/admin/shrines');
    expect(getProtectedReturnRoute('/admin/users')).toBe('/admin/users');
    expect(getProtectedReturnRoute('/admin/unknown')).toBe('/');
  });

  it('führt den einmaligen Einstieg als eigene öffentliche Route', () => {
    expect(onboardingRoute()).toBe('/onboarding');
  });

  it.each([false, true])('hält den Login bis zur geklärten Pflichtabfrage stabil (Admin: %s)', (isAdmin) => {
    expect(
      getLoginScreenDecision({
        hasCompletedOnboarding: true,
        hasProfileError: false,
        hasSession: true,
        isAdmin,
        isAuthLoading: true,
        isGroupCheckBlocking: false,
        isGroupCheckLoading: true,
      }),
    ).toBe('loading');
    expect(
      canAccessNonBlockingRoutes({
        hasProfileError: false,
        hasSession: true,
        isAuthLoading: true,
        isGroupCheckBlocking: false,
      }),
    ).toBe(false);

    expect(
      getLoginScreenDecision({
        hasCompletedOnboarding: true,
        hasProfileError: false,
        hasSession: true,
        isAdmin,
        isAuthLoading: false,
        isGroupCheckBlocking: true,
        isGroupCheckLoading: true,
      }),
    ).toBe('loading');
    expect(
      canAccessNonBlockingRoutes({
        hasProfileError: false,
        hasSession: true,
        isAuthLoading: false,
        isGroupCheckBlocking: true,
      }),
    ).toBe(false);

    expect(
      getLoginScreenDecision({
        hasCompletedOnboarding: true,
        hasProfileError: false,
        hasSession: true,
        isAdmin,
        isAuthLoading: false,
        isGroupCheckBlocking: false,
        isGroupCheckLoading: false,
      }),
    ).toBe('return');
    expect(
      canAccessNonBlockingRoutes({
        hasProfileError: false,
        hasSession: true,
        isAuthLoading: false,
        isGroupCheckBlocking: false,
      }),
    ).toBe(true);
  });

  it('führt bei einem Profil- oder Pflichtabfragefehler weiter zum Check-in', () => {
    expect(
      getLoginScreenDecision({
        hasCompletedOnboarding: true,
        hasProfileError: true,
        hasSession: true,
        isAdmin: false,
        isAuthLoading: false,
        isGroupCheckBlocking: false,
        isGroupCheckLoading: true,
      }),
    ).toBe('check-in');
    expect(
      canAccessNonBlockingRoutes({
        hasProfileError: true,
        hasSession: true,
        isAuthLoading: false,
        isGroupCheckBlocking: false,
      }),
    ).toBe(false);
  });

  it('lässt Notfallziele trotz Pflichtabfrage zu und behält die Anmeldung bei', () => {
    const state = {
      hasCompletedOnboarding: false,
      hasProfileError: false,
      hasSession: true,
      isAdmin: false,
      isAuthLoading: false,
      isGroupCheckBlocking: true,
      isGroupCheckLoading: true,
    };
    for (const route of ['/emergency', '/emergency-dashboard'] as const) {
      const bypassGroupCheck = bypassesGroupCheck(route);
      expect(bypassGroupCheck).toBe(true);
      expect(getLoginScreenDecision({ ...state, bypassGroupCheck })).toBe('return');
      expect(getLoginScreenDecision({ ...state, bypassGroupCheck, hasSession: false })).toBe('form');
      expect(getLoginScreenDecision({ ...state, bypassGroupCheck, isAuthLoading: true })).toBe('loading');
    }
    expect(bypassesGroupCheck('/bus')).toBe(false);
    expect(getLoginScreenDecision({ ...state, bypassGroupCheck: bypassesGroupCheck('/bus') })).toBe('onboarding');
  });

  it('führt das Busmanagement als geschützte interne Route', () => {
    expect(busRoute()).toBe('/bus');
    expect(protectedRoutePaths).toContain('/bus');
    expect(loginRoute(busRoute())).toEqual({
      params: { returnTo: '/bus' },
      pathname: '/login',
    });
  });

  it('verwirft das entfernte Programmpunktziel beim Login-Rücksprung', () => {
    expect(protectedRoutePaths).not.toContain('/guide');
    expect(getProtectedReturnRoute('/guide')).toBe('/');
  });

  it('führt die Reisegruppe als geschützte interne Route', () => {
    expect(groupRoute()).toBe('/group');
    expect(protectedRoutePaths).toContain('/group');
    expect(loginRoute(groupRoute())).toEqual({
      params: { returnTo: '/group' },
      pathname: '/login',
    });
  });

  it('führt das Tagesprogramm als geschützte interne Route', () => {
    expect(dailyProgramRoute()).toBe('/program');
    expect(protectedRoutePaths).toContain('/program');
    expect(loginRoute(dailyProgramRoute())).toEqual({
      params: { returnTo: '/program' },
      pathname: '/login',
    });
  });

  it('führt die Fragerundenverwaltung als eigenes geschütztes Rücksprungziel', () => {
    expect(questionRoundManagementRoute()).toBe('/question-round-management');
    expect(loginRoute(questionRoundManagementRoute())).toEqual({
      params: { returnTo: '/question-round-management' },
      pathname: '/login',
    });
  });
});
