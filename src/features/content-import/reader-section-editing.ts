import { useAuth } from '@/features/auth/auth-context';
import { createPersistentState } from '@/features/storage/persistentState';

const useSectionEditingAdmins = createPersistentState<string[]>(
  'ziyara.admin.readerSectionEditing',
  [],
  (value) => Array.isArray(value) && value.every((id) => typeof id === 'string') ? value : undefined,
);

export function useReaderSectionEditing() {
  const { profile } = useAuth();
  const adminId = profile?.role === 'admin' ? profile.user_id : undefined;
  const [adminIds, setAdminIds, loaded] = useSectionEditingAdmins();

  function setEnabled(enabled: boolean) {
    if (!adminId) return;
    setAdminIds((current) => enabled
      ? current.includes(adminId) ? current : [...current, adminId]
      : current.filter((id) => id !== adminId));
  }

  return { enabled: Boolean(adminId && adminIds.includes(adminId)), loaded, setEnabled };
}
