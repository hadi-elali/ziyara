import { Image } from 'expo-image';
import { router } from 'expo-router';
import { Pressable, ScrollView, StyleSheet, View, useWindowDimensions } from 'react-native';

import { ThemedText } from '@/components/themed-text';
import { Section } from '@/components/ui/section';
import { SymbolIcon } from '@/components/ui/symbol-icon';
import { Spacing } from '@/constants/theme';
import { cityBiographies } from '@/data/cityBiographies';
import { useI18n } from '@/features/i18n/i18n';
import { biographyRoute } from '@/features/navigation/routes';
import { useTheme } from '@/hooks/use-theme';

export function CityBiographies({ city }: { city: string }) {
  const { language, t } = useI18n();
  const { width } = useWindowDimensions();
  const theme = useTheme();
  const cityKey = city.trim().toLowerCase();
  const biographies = cityBiographies.filter((biography) => biography.city.toLowerCase() === cityKey);
  const cardWidth = Math.min(184, Math.max(130, Math.floor((width - 2 * Spacing.three - Spacing.two) / 2)));

  if (biographies.length === 0) return null;

  return (
    <Section title={t('biography.section')}>
      <ScrollView horizontal contentContainerStyle={styles.row}>
        {biographies.map(({ cover, name, slug }) => (
          <Pressable
            key={slug}
            accessibilityLabel={`${name[language]}, ${t('biography.format')}`}
            accessibilityRole="button"
            onPress={() => router.push(biographyRoute(slug))}
            style={({ pressed }) => [
              styles.card,
              { width: cardWidth, backgroundColor: theme.surface, borderColor: theme.border },
              pressed && styles.pressed,
            ]}
          >
            <Image
              accessible={false}
              contentFit="contain"
              source={cover}
              style={[styles.cover, { backgroundColor: theme.backgroundElement }]}
            />
            <View style={styles.details}>
              <ThemedText type="smallBold">{name[language]}</ThemedText>
              <View style={styles.format}>
                <SymbolIcon name="book" color={theme.textSecondary} size={14} />
                <ThemedText type="small" themeColor="textSecondary">{t('biography.format')}</ThemedText>
              </View>
            </View>
          </Pressable>
        ))}
      </ScrollView>
    </Section>
  );
}

const styles = StyleSheet.create({
  row: {
    gap: Spacing.two,
    paddingBottom: Spacing.one,
  },
  card: {
    borderRadius: 8,
    borderWidth: StyleSheet.hairlineWidth,
    overflow: 'hidden',
  },
  cover: {
    aspectRatio: 4 / 5,
    width: '100%',
  },
  details: {
    flex: 1,
    gap: Spacing.one,
    padding: Spacing.two,
  },
  format: {
    alignItems: 'center',
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: Spacing.one,
    marginTop: 'auto',
  },
  pressed: {
    opacity: 0.76,
  },
});
