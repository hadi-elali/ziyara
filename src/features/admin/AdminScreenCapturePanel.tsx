import { useRef, useState } from 'react';
import { ActivityIndicator, StyleSheet, Switch, View } from 'react-native';

import { ThemedText } from '@/components/themed-text';
import { Button } from '@/components/ui/button';
import { Card } from '@/components/ui/card';
import { Spacing } from '@/constants/theme';
import { supabase } from '@/features/auth/supabase';
import { useI18n } from '@/features/i18n/i18n';
import { withSupabaseReadTimeout } from '@/features/network/supabase-read';
import { useScreenCaptureSettings } from '@/features/privacy/screen-capture-context';
import { useTheme } from '@/hooks/use-theme';

export function AdminScreenCapturePanel() {
  const { t, isRTL } = useI18n();
  const theme = useTheme();
  const settings = useScreenCaptureSettings();
  const [isSaving, setIsSaving] = useState(false);
  const [saveError, setSaveError] = useState(false);
  const saving = useRef(false);

  if (!settings) return null;
  const { value, hasError, refresh, deviceError } = settings;
  const disabled = isSaving || value === null;

  async function save(allowed: boolean) {
    if (saving.current || value === null) return;

    saving.current = true;
    setIsSaving(true);
    setSaveError(false);
    try {
      const { error } = await withSupabaseReadTimeout((signal) =>
        supabase.rpc('admin_set_screen_capture_allowed', { p_allowed: allowed }).abortSignal(signal),
      );
      if (error) throw error;
    } catch {
      setSaveError(true);
    } finally {
      await refresh();
      saving.current = false;
      setIsSaving(false);
    }
  }

  return (
    <Card style={styles.card}>
      <ThemedText type="heading">{t('admin.privacy.title')}</ThemedText>
      <ThemedText themeColor="textSecondary" type="small">{t('admin.privacy.description')}</ThemedText>
      <View style={[styles.row, isRTL && styles.rtl]}>
        <ThemedText style={styles.label}>{t('admin.privacy.allow')}</ThemedText>
        <Switch
          accessibilityLabel={t('admin.privacy.allow')}
          accessibilityState={{ busy: isSaving, disabled }}
          disabled={disabled}
          onValueChange={(allowed) => void save(allowed)}
          trackColor={{ true: theme.accent }}
          value={value === true}
        />
      </View>
      {value === null && !hasError ? <ActivityIndicator color={theme.accent} /> : null}
      {hasError || saveError ? (
        <>
          <ThemedText accessibilityRole="alert" themeColor="danger" type="small">
            {t(saveError ? 'admin.privacy.saveError' : 'admin.privacy.loadError')}
          </ThemedText>
          <Button disabled={isSaving} icon="refresh" label={t('admin.retry')}
            onPress={() => { setSaveError(false); void refresh(); }} variant="secondary" />
        </>
      ) : null}
      {deviceError ? (
        <ThemedText accessibilityRole="alert" themeColor="danger" type="small">
          {t('admin.privacy.deviceError')}
        </ThemedText>
      ) : null}
    </Card>
  );
}

const styles = StyleSheet.create({
  card: { gap: Spacing.three },
  row: { alignItems: 'center', flexDirection: 'row', gap: Spacing.three, minHeight: 48 },
  rtl: { flexDirection: 'row-reverse' },
  label: { flex: 1 },
});
