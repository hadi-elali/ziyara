import { Redirect, type Href, useLocalSearchParams } from 'expo-router';
import { ActivityIndicator, StyleSheet } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';

import { AuthFormScreen } from '@/features/auth/AuthFormScreen';
import { useAuth } from '@/features/auth/auth-context';
import { getLoginScreenDecision } from '@/features/auth/protected-route-policy';
import { useGroupCheck } from '@/features/group-check/group-check-context';
import { bypassesGroupCheck, checkInRoute, getProtectedReturnRoute } from '@/features/navigation/routes';
import { canShowIntroBeforeLogin } from '@/features/navigation/startup-state';
import OnboardingScreen from '@/features/onboarding/OnboardingScreen';
import { useOnboarding } from '@/features/onboarding/onboarding-state';
import { useTheme } from '@/hooks/use-theme';

export default function RegisterScreen() {
  const theme = useTheme();
  const { returnTo } = useLocalSearchParams<{ returnTo?: string | string[] }>();
  const {
    hasProfileError,
    isAdmin,
    isLoading: isAuthLoading,
    session,
  } = useAuth();
  const { isBlocking, isLoading: isGroupCheckLoading } = useGroupCheck();
  const { hasCompletedOnboarding } = useOnboarding();
  const safeReturnTo = getProtectedReturnRoute(returnTo);
  // Signup receives its session before the profile and route guards are ready.
  // Keep the same loading and redirect decisions as the login screen.
  const decision = getLoginScreenDecision({
    bypassGroupCheck: bypassesGroupCheck(safeReturnTo),
    hasCompletedOnboarding,
    hasProfileError,
    hasSession: Boolean(session),
    isAdmin,
    isAuthLoading,
    isGroupCheckBlocking: isBlocking,
    isGroupCheckLoading,
  });

  if (decision === 'loading') {
    return (
      <SafeAreaView style={[styles.loading, { backgroundColor: theme.background }]}>
        <ActivityIndicator color={theme.accent} size="large" />
      </SafeAreaView>
    );
  }

  if (decision === 'onboarding') {
    return <Redirect href="/onboarding" />;
  }

  if (decision === 'check-in') {
    return (
      <Redirect
        href={checkInRoute(safeReturnTo === '/check-in' ? '/' : safeReturnTo)}
      />
    );
  }

  if (decision === 'return') {
    return <Redirect href={safeReturnTo as Href} />;
  }

  if (!hasCompletedOnboarding && canShowIntroBeforeLogin()) {
    return <OnboardingScreen />;
  }

  return (
    <AuthFormScreen
      mode="register"
      returnTo={safeReturnTo === '/' ? undefined : safeReturnTo}
    />
  );
}

const styles = StyleSheet.create({
  loading: {
    alignItems: 'center',
    flex: 1,
    justifyContent: 'center',
  },
});
