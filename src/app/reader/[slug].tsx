import * as Clipboard from 'expo-clipboard';
import { router, Stack, useLocalSearchParams } from 'expo-router';
import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { ActivityIndicator, FlatList, StyleSheet, View, type ListRenderItemInfo } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';

import { SourceReferenceList } from '@/components/source-reference-list';
import { Button } from '@/components/ui/button';
import { Screen } from '@/components/ui/screen';
import { ThemedText } from '@/components/themed-text';
import { getSourceReferencesByIds } from '@/data/sourceReferences';
import { useI18n } from '@/features/i18n/i18n';
import {
  localizeReligiousContent,
  localizeSourceReferences,
} from '@/features/i18n/localizedData';
import { singleRouteParam } from '@/features/navigation/routes';
import { ReaderPreferenceControls } from '@/features/reader/ReaderPreferenceControls';
import { ReligiousParagraph } from '@/features/reader/SegmentedReligiousText';
import { formatVisibleParagraphs, visibleReaderParagraphs } from '@/features/reader/religious-content-format';
import { useReligiousContent } from '@/features/reader/religious-content-source';
import { useBookmarks } from '@/features/storage/useBookmarks';
import { useReaderPreferences } from '@/features/storage/useReaderPreferences';
import { useReadingPosition } from '@/features/storage/useReadingPosition';
import { MaxContentWidth, Spacing } from '@/constants/theme';
import type { TextParagraph } from '@/domain/types';
import { useTheme } from '@/hooks/use-theme';

export default function ReaderScreen() {
  const params = useLocalSearchParams<{ slug?: string | string[] }>();
  const slug = singleRouteParam(params.slug);
  const { content: rawContent, errorKind, errorMessage, isLoading, refresh } = useReligiousContent(slug);
  const { isBookmarked, toggleBookmark } = useBookmarks();
  const { preferences } = useReaderPreferences();
  const { loaded: positionsLoaded, positions, saveReadingPosition } = useReadingPosition();
  const { language, t } = useI18n();
  const theme = useTheme();
  const [showDisplaySettings, setShowDisplaySettings] = useState(false);
  const content = useMemo(() => rawContent ? localizeReligiousContent(rawContent, language) : undefined, [rawContent, language]);
  const visibleParagraphs = useMemo(() => visibleReaderParagraphs(content?.paragraphs ?? [], preferences), [content, preferences]);
  const renderParagraph = useCallback(({ item }: ListRenderItemInfo<TextParagraph>) =>
    <ReligiousParagraph paragraph={item} preferences={preferences} />, [preferences]);
  const scrollViewRef = useRef<FlatList<TextParagraph>>(null);
  const restoredSlugRef = useRef<string | null>(null);
  const initialReadingPosition = content ? (positions[content.slug] ?? 0) : 0;

  useEffect(() => {
    if (!content || !positionsLoaded || restoredSlugRef.current === content.slug) {
      return;
    }

    const slugToRestore = content.slug;
    const restoreTimeout = setTimeout(() => {
      restoredSlugRef.current = slugToRestore;
      scrollViewRef.current?.scrollToOffset({ animated: false, offset: initialReadingPosition });
    }, 0);

    return () => clearTimeout(restoreTimeout);
  }, [content, initialReadingPosition, positionsLoaded]);

  if (!content && isLoading) {
    return (
      <Screen>
        <ActivityIndicator color={theme.accent} size="large" />
        <ThemedText themeColor="textSecondary">{t('reader.loading')}</ThemedText>
      </Screen>
    );
  }

  if (!content && errorKind) {
    return (
      <Screen>
        <ThemedText type="heading">{t('reader.notFound')}</ThemedText>
        <ThemedText themeColor="textSecondary">
          {errorMessage}
        </ThemedText>
        <Button icon="refresh" label={t('reader.retry')} onPress={refresh} />
      </Screen>
    );
  }

  if (!content) {
    return (
      <Screen>
        <ThemedText type="heading">{t('reader.notFound')}</ThemedText>
        <Button icon="search" label={t('reader.findContent')} onPress={() => router.push('/search')} />
      </Screen>
    );
  }

  const bookmarkKey = `content:${content.slug}`;
  const sources = content.sources ?? localizeSourceReferences(getSourceReferencesByIds(content.sourceReferences), language);
  const sourceText = sources.map((source) => source.title).join('\n');
  const copyText = () => {
    const readerText = [
      content.title,
      formatVisibleParagraphs(content.paragraphs, preferences),
      content.notes,
      sourceText ? `${t('reader.sourcesShareTitle')}\n${sourceText}` : undefined,
    ]
      .filter(Boolean)
      .join('\n\n');
    void Clipboard.setStringAsync(readerText).catch(() => undefined);
  };

  return (
    <SafeAreaView edges={['right', 'bottom', 'left']} style={[styles.screen, { backgroundColor: theme.background }]}>
      <Stack.Screen options={{ title: content.title }} />
      <FlatList
        key={content.slug}
        ref={scrollViewRef}
        data={visibleParagraphs}
        renderItem={renderParagraph}
        keyExtractor={paragraphKey}
        contentContainerStyle={styles.content}
        ItemSeparatorComponent={ParagraphSeparator}
        initialNumToRender={6}
        maxToRenderPerBatch={6}
        windowSize={7}
        removeClippedSubviews={false}
        keyboardShouldPersistTaps="handled"
        showsVerticalScrollIndicator={false}
        scrollEventThrottle={500}
        ListEmptyComponent={<ThemedText themeColor="textSecondary">{t('reader.noVisibleText')}</ThemedText>}
        onContentSizeChange={() => {
          if (!positionsLoaded || restoredSlugRef.current === content.slug) {
            return;
          }

          restoredSlugRef.current = content.slug;
          scrollViewRef.current?.scrollToOffset({
            animated: false,
            offset: positions[content.slug] ?? 0,
          });
        }}
        onScroll={(event) => {
          if (restoredSlugRef.current === content.slug) {
            saveReadingPosition(content.slug, event.nativeEvent.contentOffset.y);
          }
        }}
        ListHeaderComponent={<View style={styles.header}>
          <View
            style={[
              styles.actions,
              { backgroundColor: theme.surface, borderColor: theme.border },
            ]}>
            <Button
              icon="bookmark"
              label={isBookmarked(bookmarkKey) ? t('common.saved') : t('common.save')}
              onPress={() => toggleBookmark(bookmarkKey)}
              style={styles.actionButton}
              variant={isBookmarked(bookmarkKey) ? 'primary' : 'ghost'}
            />
            <Button
              icon="copy"
              label={t('reader.copy')}
              onPress={copyText}
              style={styles.actionButton}
              variant="ghost"
            />
            <Button
              accessibilityState={{ expanded: showDisplaySettings }}
              icon="settings"
              label={t('reader.displaySettings')}
              onPress={() => setShowDisplaySettings((isVisible) => !isVisible)}
              style={styles.actionButton}
              variant={showDisplaySettings ? 'primary' : 'ghost'}
            />
          </View>

          {showDisplaySettings ? (
            <View style={styles.settingsSection}>
              <ThemedText type="heading">{t('reader.displaySettings')}</ThemedText>
              <ReaderPreferenceControls />
            </View>
          ) : null}
        </View>}
        ListFooterComponent={
          <View
            style={[
              styles.infoCard,
              { backgroundColor: theme.surface, borderColor: theme.border },
            ]}>
            {content.notes.trim() ? <>
              <View style={styles.infoSection}>
                <ThemedText type="heading">{t('reader.notes')}</ThemedText>
                <ThemedText themeColor="textSecondary">{content.notes}</ThemedText>
              </View>
              <View style={[styles.divider, { backgroundColor: theme.border }]} />
            </> : null}
            <View style={styles.infoSection}>
              <ThemedText type="heading">{t('reader.sources')}</ThemedText>
              <SourceReferenceList showLastChecked={false} showUrl={false} sources={sources} />
            </View>
          </View>
        }
        ListFooterComponentStyle={styles.footer}
      />
    </SafeAreaView>
  );
}

function ParagraphSeparator() {
  return <View style={styles.separator} />;
}

function paragraphKey(_paragraph: TextParagraph, index: number) {
  return String(index);
}

const styles = StyleSheet.create({
  screen: { flex: 1 },
  content: {
    alignSelf: 'center',
    maxWidth: MaxContentWidth,
    padding: Spacing.three,
    paddingTop: Spacing.two,
    width: '100%',
  },
  header: { gap: Spacing.four, marginBottom: Spacing.four },
  footer: { marginTop: Spacing.four },
  separator: { height: Spacing.three },
  actions: {
    alignItems: 'center',
    borderRadius: 14,
    borderWidth: StyleSheet.hairlineWidth,
    flexDirection: 'row',
    padding: Spacing.one,
  },
  actionButton: {
    flex: 1,
    minHeight: 42,
    paddingHorizontal: Spacing.one,
  },
  settingsSection: {
    gap: Spacing.three,
  },
  infoCard: {
    borderRadius: 16,
    borderWidth: StyleSheet.hairlineWidth,
    gap: Spacing.four,
    padding: Spacing.four,
  },
  infoSection: {
    gap: Spacing.two,
  },
  divider: {
    height: StyleSheet.hairlineWidth,
  },
});
