import { useAssets } from 'expo-asset';
import { lazy, Suspense, useState } from 'react';
import { ActivityIndicator, StyleSheet, TurboModuleRegistry, View } from 'react-native';

import { ThemedText } from '@/components/themed-text';
import { Button } from '@/components/ui/button';
import { Spacing } from '@/constants/theme';
import { useI18n } from '@/features/i18n/i18n';
import { useTheme } from '@/hooks/use-theme';

const Pdf = lazy(() => import('react-native-pdf'));

export function BiographyPdfView({ asset }: { asset: number; title: string }) {
  const { t } = useI18n();
  const [attempt, setAttempt] = useState(0);

  if (!TurboModuleRegistry.get('ReactNativeBlobUtil')) {
    return (
      <View style={styles.status}>
        <ThemedText accessibilityRole="alert">{t('biography.updateRequired')}</ThemedText>
      </View>
    );
  }

  return <PdfDocument key={attempt} asset={asset} onRetry={() => setAttempt((value) => value + 1)} />;
}

function PdfDocument({ asset, onRetry }: { asset: number; onRetry: () => void }) {
  const { t } = useI18n();
  const theme = useTheme();
  const [assets, assetError] = useAssets(asset);
  const [pdfError, setPdfError] = useState(false);
  const [current, setCurrent] = useState(1);
  const [total, setTotal] = useState(0);
  const uri = assets?.[0]?.localUri;
  const spinner = <ActivityIndicator accessibilityLabel={t('biography.loading')} color={theme.accent} />;

  if (assetError || pdfError || (assets && !uri)) {
    return (
      <View style={styles.status}>
        <ThemedText accessibilityRole="alert">{t('biography.loadError')}</ThemedText>
        <Button label={t('reader.retry')} onPress={onRetry} variant="secondary" />
      </View>
    );
  }

  return (
    <>
      <View style={styles.document}>
        {uri ? (
          <Suspense fallback={spinner}>
            <Pdf
              enableDoubleTapZoom
              enablePaging
              fitPolicy={2}
              horizontal
              maxScale={5}
              minScale={1}
              onError={() => setPdfError(true)}
              onLoadComplete={setTotal}
              onPageChanged={setCurrent}
              renderActivityIndicator={() => spinner}
              showsHorizontalScrollIndicator={false}
              showsVerticalScrollIndicator={false}
              source={{ uri }}
              style={[styles.pdf, { backgroundColor: theme.background }]}
              trustAllCerts={false}
            />
          </Suspense>
        ) : spinner}
      </View>
      {total > 0 && (
        <ThemedText accessibilityLiveRegion="polite" type="small" themeColor="textSecondary" style={styles.pageNumber}>
          {t('biography.page', { current, total })}
        </ThemedText>
      )}
    </>
  );
}

const styles = StyleSheet.create({
  status: {
    alignItems: 'center',
    flex: 1,
    gap: Spacing.three,
    justifyContent: 'center',
    padding: Spacing.three,
  },
  document: {
    flex: 1,
    justifyContent: 'center',
  },
  pdf: {
    flex: 1,
  },
  pageNumber: {
    paddingVertical: Spacing.one,
    textAlign: 'center',
  },
});
