import { Asset } from 'expo-asset';
import { StyleSheet, View } from 'react-native';

import { ThemedText } from '@/components/themed-text';
import { Spacing } from '@/constants/theme';
import { useI18n } from '@/features/i18n/i18n';
import { useTheme } from '@/hooks/use-theme';

export function BiographyPdfView({ asset, title }: { asset: number; title: string }) {
  const { t } = useI18n();
  const theme = useTheme();
  const uri = Asset.fromModule(asset).uri;

  return (
    <View style={styles.reader}>
      <object
        aria-label={title}
        data={uri}
        type="application/pdf"
        style={{ border: 0, flex: 1, width: '100%', backgroundColor: theme.surface }}
      >
        <ThemedText style={styles.fallback}>{t('biography.openInBrowser')}</ThemedText>
      </object>
      <a href={uri} target="_blank" rel="noopener noreferrer" style={{ alignSelf: 'center', color: theme.accent, padding: Spacing.two }}>
        {t('biography.original')}
      </a>
    </View>
  );
}

const styles = StyleSheet.create({
  reader: {
    flex: 1,
  },
  fallback: {
    padding: Spacing.three,
    textAlign: 'center',
  },
});
