import { afterEach, beforeAll, beforeEach, expect, it, jest } from '@jest/globals';
import { FlatList, Text } from 'react-native';
import { act, create, type ReactTestRenderer } from 'react-test-renderer';

import ReaderScreen from '@/app/reader/[slug]';
import { Button } from '@/components/ui/button';
import type { ReligiousContent } from '@/domain/types';
import { defaultReaderPreferences, type ReaderPreferences } from '@/features/storage/useReaderPreferences';
import * as readerFormat from './religious-content-format';
import { FormattedReaderText } from './FormattedReaderText';

let mockContent: ReligiousContent;
let mockPreferences: ReaderPreferences;
let mockPositions: Record<string, number>;
const mockSavePosition = jest.fn<(slug: string, offset: number) => void>();
const mockCopy = jest.fn<(text: string) => Promise<void>>();
jest.mock('expo-clipboard', () => ({ setStringAsync: (text: string) => mockCopy(text) }));
jest.mock('expo-router', () => ({ Stack: { Screen: () => null }, router: { push: jest.fn() },
  useLocalSearchParams: () => ({ slug: 'reader-test' }) }));
jest.mock('./religious-content-source', () => ({ useReligiousContent: () => ({ content: mockContent,
  isLoading: false, errorKind: null, errorMessage: null, refresh: jest.fn() }) }));
jest.mock('@/features/storage/useBookmarks', () => ({ useBookmarks: () => ({ isBookmarked: () => false, toggleBookmark: jest.fn() }) }));
jest.mock('@/features/storage/useReadingPosition', () => ({ useReadingPosition: () => ({
  positions: mockPositions, loaded: true, saveReadingPosition: mockSavePosition,
}) }));
jest.mock('@/features/storage/useReaderPreferences', () => ({
  ...jest.requireActual<typeof import('@/features/storage/useReaderPreferences')>('@/features/storage/useReaderPreferences'),
  useReaderPreferences: () => ({ preferences: mockPreferences }),
}));
jest.mock('@/features/i18n/i18n', () => ({ useI18n: () => ({ language: 'en', t: (key: string) => key }) }));
jest.mock('@/features/i18n/localizedData', () => ({ localizeReligiousContent: (content: ReligiousContent) => content,
  localizeSourceReferences: () => [] }));
jest.mock('@/hooks/use-theme', () => ({ useTheme: () => ({ background: '#eee', surface: '#fff', text: '#111',
  textSecondary: '#555', border: '#ccc', accent: '#176', accentSoft: '#efe' }) }));
jest.mock('@/constants/theme', () => ({ MaxContentWidth: 840, Fonts: { serif: 'serif' },
  Spacing: { one: 4, two: 8, three: 16, four: 24, five: 32 } }));
jest.mock('./ReaderPreferenceControls', () => {
  const { Text } = jest.requireActual<typeof import('react-native')>('react-native');
  return { ReaderPreferenceControls: () => <Text>Preference controls</Text> };
});
jest.mock('./FormattedReaderText', () => {
  const { Text } = jest.requireActual<typeof import('react-native')>('react-native');
  return { FormattedReaderText: ({ text }: { text: string }) => <Text>{text}</Text> };
});
jest.mock('@/components/source-reference-list', () => {
  const { Text } = jest.requireActual<typeof import('react-native')>('react-native');
  return { SourceReferenceList: () => <Text>Sources</Text> };
});
jest.mock('@/components/ui/button', () => ({ Button: (props: import('@/components/ui/button').ButtonProps) => {
  const { Pressable, Text } = jest.requireActual<typeof import('react-native')>('react-native');
  return <Pressable accessibilityLabel={props.label} onPress={props.onPress}><Text>{props.label}</Text></Pressable>;
} }));

let renderer: ReactTestRenderer;
const texts = () => renderer.root.findAllByType(Text).map((node) => node.props.children);
const button = (label: string) => renderer.root.findAllByType(Button).find((node) => node.props.label === label)!;
beforeAll(() => { (globalThis as { IS_REACT_ACT_ENVIRONMENT?: boolean }).IS_REACT_ACT_ENVIRONMENT = true; });
beforeEach(() => {
  jest.useFakeTimers();
  jest.clearAllMocks();
  jest.spyOn(FlatList.prototype, 'scrollToOffset').mockImplementation(() => {});
  mockCopy.mockResolvedValue(undefined);
  mockPositions = {};
  mockPreferences = { ...defaultReaderPreferences, translationLanguage: 'en' };
  mockContent = { id: 'reader-test', slug: 'reader-test', title: 'Synthetic reader', type: 'instruction',
    notes: '', sources: [], sourceReferences: ['synthetic'], language: 'English', version: '1', verificationStatus: 'needs_review',
    paragraphs: Array.from({ length: 1000 }, (_, i) => ({ arabic: `نص تجريبي ${i}`, transliteration: `latin ${i}`,
      translation_de: '', translation_en: `English ${i}` })),
  };
});
afterEach(async () => {
  await act(async () => renderer?.unmount());
  jest.clearAllTimers(); jest.useRealTimers(); jest.restoreAllMocks();
});

it('opens a thousand-paragraph document with only the first window of cards rendered', async () => {
  await act(async () => { renderer = create(<ReaderScreen />); });
  expect(renderer.root.findByType(FlatList).props.data).toHaveLength(1000);
  expect(texts()).toContain('English 0');
  expect(texts()).not.toContain('English 999');
  expect(texts().filter((text) => typeof text === 'string' && /^English \d+$/.test(text))).toHaveLength(6);
});

it('formats the full document only when copying, including paragraphs outside the visible window', async () => {
  const format = jest.spyOn(readerFormat, 'formatVisibleParagraphs');
  await act(async () => { renderer = create(<ReaderScreen />); });
  expect(format).not.toHaveBeenCalled();
  await act(async () => button('reader.copy').props.onPress());
  expect(format).toHaveBeenCalledTimes(1);
  expect(mockCopy).toHaveBeenCalledWith(expect.stringContaining('English 999'));
});

it('updates card visibility, translation fallback and font sizes with reader preferences', async () => {
  mockContent = { ...mockContent, paragraphs: mockContent.paragraphs.slice(0, 2) };
  mockContent.paragraphs[1] = { ...mockContent.paragraphs[1], translation_de: 'Deutscher Text' };
  await act(async () => { renderer = create(<ReaderScreen />); });
  expect(texts()).toContain('EN');
  mockPreferences = { ...mockPreferences, translationLanguage: 'de', showArabic: false, showTransliteration: false, translationFontScale: 1.4 };
  await act(async () => renderer.update(<ReaderScreen />));
  expect(texts()).toContain('English 0');
  expect(texts()).toContain('Deutscher Text');
  expect(texts()).toContain('DE');
  expect(texts()).not.toContain('نص تجريبي 0');
  expect(texts()).not.toContain('latin 0');
  expect(renderer.root.findAllByType(FormattedReaderText).find((node) => node.props.text === 'Deutscher Text')?.props.fontSize).toBe(16 * 1.4);
});

it('shows the empty-visibility message while retaining display controls', async () => {
  mockPreferences = { ...mockPreferences, showArabic: false, showTranslation: false, showTransliteration: false };
  await act(async () => { renderer = create(<ReaderScreen />); });
  expect(texts()).toContain('reader.noVisibleText');
  await act(async () => button('reader.displaySettings').props.onPress());
  expect(texts()).toContain('Preference controls');
});

it('restores the saved scroll offset and continues saving reading progress', async () => {
  mockPositions = { 'reader-test': 2400 };
  await act(async () => { renderer = create(<ReaderScreen />); });
  await act(async () => renderer.root.findByType(FlatList).props.onContentSizeChange(400, 50000));
  expect(FlatList.prototype.scrollToOffset).toHaveBeenCalledWith({ animated: false, offset: 2400 });
  await act(async () => renderer.root.findByType(FlatList).props.onScroll({ nativeEvent: { contentOffset: { y: 2700 } } }));
  expect(mockSavePosition).toHaveBeenCalledWith('reader-test', 2700);
});
