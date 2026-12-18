import * as Clipboard from 'expo-clipboard';
import { router, Stack, useLocalSearchParams } from 'expo-router';
import { useCallback, useMemo, useState } from 'react';
import { ActivityIndicator, FlatList, StyleSheet, View, type ListRenderItemInfo } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';

import { SourceUrlLink } from '@/components/source-reference-list';
import { Button } from '@/components/ui/button';
import { Screen } from '@/components/ui/screen';
import { ThemedText } from '@/components/themed-text';
import { basmalaParagraph } from '@/data/religiousContent';
import { getSourceReferencesByIds } from '@/data/sourceReferences';
import { useAuth } from '@/features/auth/auth-context';
import { useReaderSectionEditing } from '@/features/content-import/reader-section-editing';
import { useI18n } from '@/features/i18n/i18n';
import { localizeReligiousContent } from '@/features/i18n/localizedData';
import { adminReaderEditRoute, singleRouteParam } from '@/features/navigation/routes';
import { ReaderPreferenceControls } from '@/features/reader/ReaderPreferenceControls';
import { ReligiousParagraph } from '@/features/reader/SegmentedReligiousText';
import { formatVisibleParagraphs, getReaderBasmala, isReaderParagraphVisible } from '@/features/reader/religious-content-format';
import { useReligiousContent } from '@/features/reader/religious-content-source';
import { useReaderScrollPosition } from '@/features/reader/useReaderScrollPosition';
import { useBookmarks } from '@/features/storage/useBookmarks';
import { useReaderPreferences } from '@/features/storage/useReaderPreferences';
import { MaxContentWidth, Spacing } from '@/constants/theme';
import type { TextParagraph } from '@/domain/types';
import { useTheme } from '@/hooks/use-theme';

type ReaderBlock = { paragraph: TextParagraph; number: number | null };

export default function ReaderScreen() {
  const params = useLocalSearchParams<{ slug?: string | string[] }>();
  const slug = singleRouteParam(params.slug);
  const { content: rawContent, errorKind, errorMessage, isLoading, refresh } = useReligiousContent(slug);
  const { isAdmin } = useAuth();
  const { enabled: sectionEditingEnabled } = useReaderSectionEditing();
  const { isBookmarked, toggleBookmark } = useBookmarks();
  const { preferences } = useReaderPreferences();
  const { language, t } = useI18n();
  const theme = useTheme();
  const [showDisplaySettings, setShowDisplaySettings] = useState(false);
  const content = useMemo(() => rawContent ? localizeReligiousContent(rawContent, language) : undefined, [rawContent, language]);
  const editableContentId = isAdmin && content?.isImported ? content.id : undefined;
  const readerBlocks = useMemo(() => {
    const blocks: ReaderBlock[] = (content?.paragraphs ?? []).map((paragraph, index) => ({ paragraph, number: index + 1 }));
    const basmala = getReaderBasmala(rawContent);
    if (basmala?.isExisting) {
      const block = blocks[basmala.index];
      block.paragraph = { ...block.paragraph, arabic: basmalaParagraph.arabic };
    } else if (basmala) {
      blocks.splice(basmala.index, 0, { paragraph: basmalaParagraph, number: null });
    }
    return blocks;
  }, [content, rawContent]);
  const visibleParagraphs = useMemo(() => readerBlocks.filter(({ paragraph }) =>
    isReaderParagraphVisible(paragraph, preferences)), [readerBlocks, preferences]);
  const renderParagraph = useCallback(({ item: { paragraph, number } }: ListRenderItemInfo<ReaderBlock>) => (
    <View style={styles.paragraph}>
      <ReligiousParagraph paragraph={paragraph} preferences={preferences} />
      {sectionEditingEnabled && editableContentId && number !== null ? <Button
        icon="edit"
        label={t('contentImport.editBlockNumber', { number })}
        onPress={() => router.push(adminReaderEditRoute(editableContentId, number))}
        size="compact"
        variant="ghost"
      /> : null}
    </View>
  ), [editableContentId, preferences, sectionEditingEnabled, t]);
  const resumableSlug = content?.type === 'dua' ? undefined : content?.slug;
  const { listRef, onScroll, onScrollEnd, restoreReadingPosition } = useReaderScrollPosition<ReaderBlock>(resumableSlug);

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
  const sources = content.sources ?? getSourceReferencesByIds(content.sourceReferences);
  const sourceUrls = [...new Set(sources.map(({ url }) => url?.trim() ?? '').filter(Boolean))];
  const copyText = () => {
    const readerText = [
      content.title,
      formatVisibleParagraphs(readerBlocks.map(({ paragraph }) => paragraph), preferences),
      sourceUrls.length ? `${t('reader.sourcesShareTitle')}\n${sourceUrls.join('\n')}` : undefined,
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
        ref={listRef}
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
        scrollEventThrottle={16}
        ListEmptyComponent={<ThemedText themeColor="textSecondary">{t('reader.noVisibleText')}</ThemedText>}
        onContentSizeChange={restoreReadingPosition}
        onScroll={onScroll}
        onScrollEndDrag={onScrollEnd}
        onMomentumScrollEnd={onScrollEnd}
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
              size="compact"
              style={styles.actionButton}
              variant={isBookmarked(bookmarkKey) ? 'primary' : 'ghost'}
            />
            <Button
              icon="copy"
              label={t('reader.copy')}
              onPress={copyText}
              size="compact"
              style={styles.actionButton}
              variant="ghost"
            />
            <Button
              accessibilityState={{ expanded: showDisplaySettings }}
              icon="settings"
              label={t('reader.displaySettings')}
              onPress={() => setShowDisplaySettings((isVisible) => !isVisible)}
              size="compact"
              style={styles.actionButton}
              variant={showDisplaySettings ? 'primary' : 'ghost'}
            />
            {editableContentId ? (
              <Button
                icon="edit"
                label={t('contentImport.editText')}
                onPress={() => router.push(adminReaderEditRoute(editableContentId))}
                size="compact"
                style={styles.actionButton}
                variant="ghost"
              />
            ) : null}
          </View>

          {showDisplaySettings ? (
            <View style={styles.settingsSection}>
              <ThemedText type="heading">{t('reader.displaySettings')}</ThemedText>
              <ReaderPreferenceControls paragraphs={rawContent?.paragraphs ?? []} />
            </View>
          ) : null}
        </View>}
        ListFooterComponent={sourceUrls.length > 0 ? (
          <View
            style={[
              styles.infoCard,
              { backgroundColor: theme.surface, borderColor: theme.border },
            ]}>
            <View style={styles.infoSection}>
              <ThemedText type="heading">{t('reader.sources')}</ThemedText>
              {sourceUrls.map((url) => <SourceUrlLink key={url} url={url} />)}
            </View>
          </View>
        ) : undefined}
        ListFooterComponentStyle={styles.footer}
      />
    </SafeAreaView>
  );
}

function ParagraphSeparator() {
  return <View style={styles.separator} />;
}

function paragraphKey(block: ReaderBlock) {
  return String(block.number ?? 'basmala');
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
  paragraph: { gap: Spacing.one },
  actions: {
    borderRadius: 14,
    borderWidth: StyleSheet.hairlineWidth,
    flexDirection: 'row',
    flexWrap: 'wrap',
    padding: Spacing.one,
  },
  actionButton: {
    alignSelf: 'stretch',
    flexGrow: 1,
    gap: Spacing.half,
    maxWidth: '100%',
    paddingHorizontal: Spacing.half,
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
});
