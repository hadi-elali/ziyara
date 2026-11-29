import { useAuth } from '@/features/auth/auth-context';
import { useGroupCheck } from '@/features/group-check/group-check-context';
import { getSupabaseReadFailureKind } from '@/features/network/supabase-read';
import { useOnboarding } from '@/features/onboarding/onboarding-state';
import { useReaderCatalog } from './reader-catalog';

export function useOfflineReaderAccess() {
  const { session, hasProfileError, isLoading, profileRefreshError } = useAuth();
  const { activeCheck, hasSyncError, syncErrorKind } = useGroupCheck();
  const { hasCompletedOnboarding } = useOnboarding();
  const { contents, errorKind } = useReaderCatalog();
  if (!session || isLoading || activeCheck || !(hasProfileError || (hasCompletedOnboarding && hasSyncError))) return false;
  const profileErrorKind = profileRefreshError && getSupabaseReadFailureKind(profileRefreshError);
  return [profileErrorKind, syncErrorKind, errorKind].some((kind) => kind === 'offline' || kind === 'timeout')
    && contents.some((text) => text.paragraphs.length > 0);
}
