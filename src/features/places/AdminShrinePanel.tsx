import { router } from 'expo-router';
import { useRef, useState } from 'react';
import { ActivityIndicator, Keyboard, StyleSheet, TextInput, View, type ScrollView } from 'react-native';

import { ThemedText } from '@/components/themed-text';
import { Button } from '@/components/ui/button';
import { Card } from '@/components/ui/card';
import { Screen } from '@/components/ui/screen';
import { Section } from '@/components/ui/section';
import { Spacing } from '@/constants/theme';
import { useAuth } from '@/features/auth/auth-context';
import { useI18n } from '@/features/i18n/i18n';
import { localizeCityName } from '@/features/i18n/localizedData';
import { placeRoute } from '@/features/navigation/routes';
import { getOriginalErrorMessage } from '@/features/network/supabase-read';
import { useTheme } from '@/hooks/use-theme';
import { createShrine, usePlaceCatalog } from './place-catalog';
import { newShrineDraft, shrineDraftError, type ShrineDraft } from './shrine-data';

const fields: { key: keyof Omit<ShrineDraft, 'id'>; label: string; max: number; multiline?: boolean; ltr?: boolean; numeric?: boolean }[] = [
  { key: 'name', label: 'shrines.name', max: 200 },
  { key: 'city', label: 'shrines.city', max: 100 },
  { key: 'province', label: 'shrines.province', max: 100 },
  { key: 'description', label: 'shrines.about', max: 10000, multiline: true },
  { key: 'latitude', label: 'shrines.latitude', max: 24, ltr: true, numeric: true },
  { key: 'longitude', label: 'shrines.longitude', max: 24, ltr: true, numeric: true },
  { key: 'sourceUrl', label: 'shrines.sourceUrl', max: 2000, ltr: true },
  { key: 'imageUrl', label: 'shrines.imageUrl', max: 2000, ltr: true },
];

export function AdminShrinePanel() {
  const { profile } = useAuth();
  const { isRTL, language, t } = useI18n();
  const theme = useTheme();
  const { places, error: loadError, isLoading, refresh, addShrine } = usePlaceCatalog();
  const [draft, setDraft] = useState(newShrineDraft);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [savedSlug, setSavedSlug] = useState<string | null>(null);
  const mutation = useRef(false);
  const scroll = useRef<ScrollView>(null);

  if (profile?.role !== 'admin') return null;

  const save = async () => {
    if (mutation.current) return;
    setError(null);
    const validationError = shrineDraftError(draft);
    if (validationError) { setError(t(validationError)); return; }
    mutation.current = true;
    setBusy(true);
    setSavedSlug(null);
    try {
      const row = await createShrine(draft);
      addShrine(row);
      setSavedSlug(row.slug);
      setDraft(newShrineDraft());
      Keyboard.dismiss();
      scroll.current?.scrollTo({ y: 0, animated: true });
    } catch (cause) {
      const message = getOriginalErrorMessage(cause);
      setError(message?.startsWith('shrines.') ? t(message) : `${t('shrines.saveError')}${message ? `\n${message}` : ''}`);
    } finally {
      mutation.current = false;
      setBusy(false);
    }
  };

  return <Screen scrollViewRef={scroll} automaticallyAdjustKeyboardInsets safeAreaEdges={['right', 'bottom', 'left']}>
    <Section title={t('shrines.new')}>
      <ThemedText type="small" themeColor="textSecondary">{t('shrines.coordinates')}</ThemedText>
      {savedSlug ? <View accessibilityLiveRegion="polite" style={styles.field}>
        <ThemedText themeColor="success">{t('shrines.saved')}</ThemedText>
        <Button label={t('shrines.open')} variant="secondary" onPress={() => router.push(placeRoute(savedSlug))} />
      </View> : null}
      {fields.map((field) => <View key={field.key} style={styles.field}>
        <ThemedText type="smallBold">{t(field.label)}</ThemedText>
        <TextInput accessibilityLabel={t(field.label)} value={draft[field.key]} editable={!busy}
          onChangeText={(value) => { setDraft((previous) => ({ ...previous, [field.key]: value })); setError(null); }}
          maxLength={field.max} multiline={field.multiline} autoCorrect={!field.ltr} autoCapitalize={field.ltr ? 'none' : 'sentences'}
          keyboardType={field.numeric ? 'numbers-and-punctuation' : field.ltr ? 'url' : 'default'}
          style={[styles.input, field.multiline && styles.multiline, { color: theme.text, borderColor: theme.border,
            backgroundColor: theme.surface, textAlign: !field.ltr && isRTL ? 'right' : 'left',
            writingDirection: !field.ltr && isRTL ? 'rtl' : 'ltr' }]} />
        {field.key === 'city' ? <View style={styles.cities}>
          {[...new Set(places.map((place) => place.city))].map((city) => <Button key={city} disabled={busy}
            label={localizeCityName(city, language)} size="compact" variant="secondary"
            onPress={() => { setDraft((previous) => ({ ...previous, city })); setError(null); }} />)}
        </View> : null}
      </View>)}
      <ThemedText type="small" themeColor="textSecondary">{t('shrines.review')}</ThemedText>
      {error ? <ThemedText accessibilityRole="alert" accessibilityLiveRegion="polite" themeColor="danger">{error}</ThemedText> : null}
      <Button disabled={busy} label={t(busy ? 'shrines.saving' : 'shrines.save')} onPress={() => void save()} />
    </Section>
    <Section title={t('shrines.added')}>
      {isLoading ? <ActivityIndicator accessibilityLabel={t('shrines.loading')} color={theme.accent} /> : null}
      {loadError ? <View style={styles.field}>
        <ThemedText themeColor="danger">{t('shrines.loadError')}</ThemedText>
        {loadError !== 'shrines.loadError' ? <ThemedText type="small" themeColor="danger">{loadError.startsWith('shrines.') ? t(loadError) : loadError}</ThemedText> : null}
        <Button label={t('shrines.retry')} variant="secondary" onPress={() => void refresh()} />
      </View> : null}
      {places.filter((place) => place.isRemote).map((place) => <Card key={place.id} onPress={() => router.push(placeRoute(place.slug))}>
        <ThemedText type="smallBold">{place.name}</ThemedText>
        <ThemedText type="small" themeColor="textSecondary">{localizeCityName(place.city, language)}</ThemedText>
      </Card>)}
      {!isLoading && !loadError && !places.some((place) => place.isRemote) ? <ThemedText themeColor="textSecondary">{t('shrines.empty')}</ThemedText> : null}
    </Section>
  </Screen>;
}

const styles = StyleSheet.create({
  cities: { flexDirection: 'row', flexWrap: 'wrap', gap: Spacing.two },
  field: { gap: Spacing.two },
  input: { borderRadius: 8, borderWidth: 1, minHeight: 48, padding: Spacing.three, fontSize: 16 },
  multiline: { minHeight: 120, textAlignVertical: 'top' },
});
