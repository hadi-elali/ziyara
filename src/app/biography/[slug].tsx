import { router, Stack, useLocalSearchParams } from 'expo-router';
import { SafeAreaView } from 'react-native-safe-area-context';

import { ThemedText } from '@/components/themed-text';
import { Button } from '@/components/ui/button';
import { Screen } from '@/components/ui/screen';
import { cityBiographies } from '@/data/cityBiographies';
import { useI18n } from '@/features/i18n/i18n';
import { singleRouteParam } from '@/features/navigation/routes';
import { BiographyPdfView } from '@/features/places/BiographyPdfView';
import { useTheme } from '@/hooks/use-theme';

export function generateStaticParams() {
  return cityBiographies.map(({ slug }) => ({ slug }));
}

export default function BiographyScreen() {
  const { slug } = useLocalSearchParams<{ slug?: string | string[] }>();
  const { language, t } = useI18n();
  const theme = useTheme();
  const biographySlug = singleRouteParam(slug);
  const biography = cityBiographies.find((entry) => entry.slug === biographySlug);

  if (!biography) {
    return (
      <Screen safeAreaEdges={['right', 'bottom', 'left']}>
        <ThemedText type="heading">{t('biography.notFound')}</ThemedText>
        <Button
          label={t('common.back')}
          onPress={() => router.canGoBack() ? router.back() : router.replace('/')}
        />
      </Screen>
    );
  }

  const title = biography.name[language];
  return (
    <SafeAreaView edges={['right', 'bottom', 'left']} style={{ flex: 1, backgroundColor: theme.background }}>
      <Stack.Screen options={{ title }} />
      <BiographyPdfView key={biography.slug} asset={biography.pdf} title={title} />
    </SafeAreaView>
  );
}
