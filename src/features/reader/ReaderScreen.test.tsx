import { afterEach, beforeAll, beforeEach, expect, it, jest } from '@jest/globals';
import { router } from 'expo-router';
import { AppState, FlatList, Text } from 'react-native';
import { act, create, type ReactTestRenderer } from 'react-test-renderer';

import ReaderScreen from '@/app/reader/[slug]';
import { Button } from '@/components/ui/button';
import { religiousContent } from '@/data/religiousContent';
import type { ReligiousContent } from '@/domain/types';
import { defaultReaderPreferences, type ReaderPreferences } from '@/features/storage/useReaderPreferences';
import { ReaderPreferenceControls } from './ReaderPreferenceControls';
import * as readerFormat from './religious-content-format';
import { FormattedReaderText } from './FormattedReaderText';

let mockContent: ReligiousContent;
let mockIsAdmin: boolean;
let mockPreferences: ReaderPreferences;
let mockPositions: Record<string, number>;
const mockSavePosition = jest.fn<(slug: string, offset: number) => void>();
const mockCopy = jest.fn<(text: string) => Promise<void>>();
const mockSetTranslationLanguage = jest.fn<(language: ReaderPreferences['translationLanguage']) => void>();
jest.mock('expo-clipboard', () => ({ setStringAsync: (text: string) => mockCopy(text) }));
jest.mock('expo-router', () => ({ Stack: { Screen: () => null }, router: { push: jest.fn() },
  useLocalSearchParams: () => ({ slug: 'reader-test' }) }));
jest.mock('@/features/auth/auth-context', () => ({ useAuth: () => ({ isAdmin: mockIsAdmin }) }));
jest.mock('./religious-content-source', () => ({ useReligiousContent: () => ({ content: mockContent,
  isLoading: false, errorKind: null, errorMessage: null, refresh: jest.fn() }) }));
jest.mock('@/features/storage/useBookmarks', () => ({ useBookmarks: () => ({ isBookmarked: () => false, toggleBookmark: jest.fn() }) }));
jest.mock('@/features/storage/useReadingPosition', () => ({ useReadingPosition: () => ({
  positions: mockPositions, loaded: true, saveReadingPosition: mockSavePosition,
}) }));
jest.mock('@/features/storage/useReaderPreferences', () => ({
  ...jest.requireActual<typeof import('@/features/storage/useReaderPreferences')>('@/features/storage/useReaderPreferences'),
  useReaderPreferences: () => ({ preferences: mockPreferences, setTranslationLanguage: mockSetTranslationLanguage }),
}));
jest.mock('@/features/i18n/i18n', () => ({ useI18n: () => ({ language: 'en',
  t: (key: string, params?: { number: number }) => key === 'contentImport.editBlockNumber' ? `${key}.${params?.number}` : key,
}) }));
jest.mock('@/features/i18n/localizedData', () => ({ localizeReligiousContent: (content: ReligiousContent) => content,
  localizeSourceReferences: () => [] }));
jest.mock('@/hooks/use-theme', () => ({ useTheme: () => ({ background: '#eee', surface: '#fff', text: '#111',
  textSecondary: '#555', border: '#ccc', accent: '#176', accentSoft: '#efe' }) }));
jest.mock('@/constants/theme', () => ({ MaxContentWidth: 840, Fonts: { serif: 'serif' },
  Spacing: { one: 4, two: 8, three: 16, four: 24, five: 32 } }));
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
const translationChoices = () => renderer.root.findAll((node) => node.props.accessibilityRole === 'radio' && typeof node.props.onPress === 'function');
const translationLabels = () => translationChoices().map((node) => node.findByType(Text).props.children);
beforeAll(() => { (globalThis as { IS_REACT_ACT_ENVIRONMENT?: boolean }).IS_REACT_ACT_ENVIRONMENT = true; });
beforeEach(() => {
  jest.useFakeTimers();
  jest.clearAllMocks();
  jest.spyOn(FlatList.prototype, 'scrollToOffset').mockImplementation(() => {});
  mockCopy.mockResolvedValue(undefined);
  mockSetTranslationLanguage.mockImplementation((translationLanguage) => {
    mockPreferences = { ...mockPreferences, translationLanguage };
  });
  mockPositions = {};
  mockIsAdmin = false;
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

it('opens the current imported text in the admin editor using the document ID', async () => {
  mockIsAdmin = true;
  mockContent = { ...mockContent, id: 'imported-dua-id', type: 'dua', isImported: true };
  await act(async () => { renderer = create(<ReaderScreen />); });
  await act(async () => button('contentImport.editText').props.onPress());
  expect(router.push).toHaveBeenCalledWith({
    pathname: '/admin/[section]', params: { section: 'content', contentId: 'imported-dua-id' },
  });
});

it('opens the original section number even when reader settings hide an earlier section', async () => {
  mockIsAdmin = true;
  mockPreferences = { ...mockPreferences, showArabic: false, showTransliteration: false };
  mockContent = { ...mockContent, isImported: true, paragraphs: [
    { arabic: 'نص تجريبي', transliteration: '', translation_de: '' },
    mockContent.paragraphs[0],
  ] };
  await act(async () => { renderer = create(<ReaderScreen />); });
  expect(button('contentImport.editBlockNumber.1')).toBeUndefined();
  await act(async () => button('contentImport.editBlockNumber.2').props.onPress());
  expect(router.push).toHaveBeenCalledWith({
    pathname: '/admin/[section]', params: { section: 'content', contentId: mockContent.id, block: '2' },
  });
});

it.each([
  { isAdmin: false, isImported: true },
  { isAdmin: true, isImported: false },
])('hides the edit action for admin=$isAdmin and imported=$isImported', async ({ isAdmin, isImported }) => {
  mockIsAdmin = isAdmin;
  mockContent = { ...mockContent, isImported };
  await act(async () => { renderer = create(<ReaderScreen />); });
  expect(button('contentImport.editText')).toBeUndefined();
  expect(button('contentImport.editBlockNumber.1')).toBeUndefined();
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
  expect(renderer.root.findByType(ReaderPreferenceControls)).toBeDefined();
});

it.each(['de', 'both'] as const)('offers only English when German is missing despite a saved %s preference', async (translationLanguage) => {
  mockPreferences = { ...mockPreferences, translationLanguage };
  mockContent.paragraphs[0].translation_de = ' \n\t ';
  await act(async () => { renderer = create(<ReaderScreen />); });
  await act(async () => button('reader.displaySettings').props.onPress());
  expect(translationLabels()).toEqual(['reader.language.en']);
  expect(translationChoices()[0].props.accessibilityState.checked).toBe(true);
  expect(texts()).toContain('English 0');
  expect(mockSetTranslationLanguage).not.toHaveBeenCalled();
});

it('updates available languages with the document and retains the saved preference', async () => {
  mockPreferences = { ...mockPreferences, translationLanguage: 'de' };
  await act(async () => { renderer = create(<ReaderScreen />); });
  await act(async () => button('reader.displaySettings').props.onPress());
  expect(translationLabels()).toEqual(['reader.language.en']);

  mockContent = { ...mockContent, slug: 'reader-bilingual', paragraphs: mockContent.paragraphs.map((paragraph, index) =>
    index === 999 ? { ...paragraph, translation_de: 'Deutsches Beispiel' } : paragraph) };
  await act(async () => renderer.update(<ReaderScreen />));
  expect(translationLabels()).toEqual(['reader.language.de', 'reader.language.en', 'reader.language.both']);
  expect(translationChoices()[0].props.accessibilityState.checked).toBe(true);
  await act(async () => translationChoices()[2].props.onPress());
  await act(async () => renderer.update(<ReaderScreen />));
  expect(mockSetTranslationLanguage).toHaveBeenCalledWith('both');
  expect(translationChoices()[2].props.accessibilityState.checked).toBe(true);

  mockContent = { ...mockContent, slug: 'reader-german', paragraphs: [{
    arabic: '', transliteration: '', translation_de: 'Deutsches Beispiel', translation_en: '',
  }] };
  await act(async () => renderer.update(<ReaderScreen />));
  expect(translationLabels()).toEqual(['reader.language.de']);
  expect(translationChoices()[0].props.accessibilityState.checked).toBe(true);
  expect(mockPreferences.translationLanguage).toBe('both');
});

it('hides translation choices for missing translations and bundled placeholder text', async () => {
  mockContent = { ...mockContent, paragraphs: [{ arabic: 'نص تجريبي', transliteration: '', translation_de: '' }] };
  await act(async () => { renderer = create(<ReaderScreen />); });
  await act(async () => button('reader.displaySettings').props.onPress());
  expect(translationChoices()).toHaveLength(0);
  expect(texts()).not.toContain('reader.translationLanguage');

  mockContent = religiousContent.find((content) => content.slug === 'ziyarat-arbaeen-placeholder')!;
  await act(async () => renderer.update(<ReaderScreen />));
  expect(translationChoices()).toHaveLength(0);
  expect(texts()).not.toContain('reader.translationLanguage');
});

it('restores the saved scroll offset and continues saving reading progress', async () => {
  mockPositions = { 'reader-test': 2400 };
  await act(async () => { renderer = create(<ReaderScreen />); });
  await act(async () => renderer.root.findByType(FlatList).props.onContentSizeChange(400, 50000));
  expect(FlatList.prototype.scrollToOffset).toHaveBeenCalledWith({ animated: false, offset: 2400 });
  await act(async () => renderer.root.findByType(FlatList).props.onScroll({ nativeEvent: { contentOffset: { y: 2700 } } }));
  expect(mockSavePosition).not.toHaveBeenCalled();
  await act(async () => renderer.root.findByType(FlatList).props.onMomentumScrollEnd({ nativeEvent: { contentOffset: { y: 2700 } } }));
  expect(mockSavePosition).toHaveBeenCalledWith('reader-test', 2700);
});

it('opens a dua at the beginning even after scrolling away and reopening it', async () => {
  mockContent = { ...mockContent, type: 'dua' };
  mockPositions = { 'reader-test': 2400 };

  for (let visit = 0; visit < 2; visit += 1) {
    await act(async () => { renderer = create(<ReaderScreen />); });
    const list = renderer.root.findByType(FlatList);
    await act(async () => list.props.onContentSizeChange(400, 50000));
    await act(async () => jest.advanceTimersByTime(500));
    expect(texts()).toContain('English 0');
    expect(FlatList.prototype.scrollToOffset).not.toHaveBeenCalled();

    await act(async () => list.props.onMomentumScrollEnd({ nativeEvent: { contentOffset: { y: 1500 } } }));
    await act(async () => renderer.unmount());
  }
  expect(mockSavePosition).not.toHaveBeenCalled();
});

it('resumes another text again after opening a dua in the same reader', async () => {
  const instruction = mockContent;
  mockPositions = { 'reader-test': 600, 'reader-dua': 2400 };
  await act(async () => { renderer = create(<ReaderScreen />); });
  const layoutList = () => renderer.root.findByType(FlatList).props.onContentSizeChange(400, 50000);
  await act(async () => layoutList());

  mockContent = { ...instruction, slug: 'reader-dua', type: 'dua' };
  await act(async () => renderer.update(<ReaderScreen />));
  await act(async () => layoutList());

  mockContent = instruction;
  await act(async () => renderer.update(<ReaderScreen />));
  await act(async () => layoutList());
  expect(jest.mocked(FlatList.prototype.scrollToOffset).mock.calls).toEqual([
    [{ animated: false, offset: 600 }],
    [{ animated: false, offset: 600 }],
  ]);
});

it('buffers continuous scrolling and saves only the latest position after a pause', async () => {
  await act(async () => { renderer = create(<ReaderScreen />); });
  await act(async () => renderer.root.findByType(FlatList).props.onContentSizeChange(400, 50000));
  const onScroll = renderer.root.findByType(FlatList).props.onScroll;

  await act(async () => {
    for (let frame = 1; frame <= 120; frame += 1) {
      onScroll({ nativeEvent: { contentOffset: { y: frame * 20 } } });
      jest.advanceTimersByTime(16);
    }
  });
  expect(mockSavePosition).not.toHaveBeenCalled();

  await act(async () => jest.advanceTimersByTime(500));
  expect(mockSavePosition.mock.calls).toEqual([['reader-test', 2400]]);
});

it('saves the final drag offset immediately and clamps negative overscroll', async () => {
  await act(async () => { renderer = create(<ReaderScreen />); });
  await act(async () => renderer.root.findByType(FlatList).props.onContentSizeChange(400, 50000));
  await act(async () => renderer.root.findByType(FlatList).props.onScrollEndDrag({ nativeEvent: { contentOffset: { y: -30 } } }));
  expect(mockSavePosition.mock.calls).toEqual([['reader-test', 0]]);
  await act(async () => jest.advanceTimersByTime(1000));
  expect(mockSavePosition).toHaveBeenCalledTimes(1);
});

it('saves pending progress when leaving before the pause timeout', async () => {
  await act(async () => { renderer = create(<ReaderScreen />); });
  await act(async () => renderer.root.findByType(FlatList).props.onContentSizeChange(400, 50000));
  await act(async () => renderer.root.findByType(FlatList).props.onScroll({ nativeEvent: { contentOffset: { y: 1800 } } }));
  await act(async () => renderer.unmount());
  expect(mockSavePosition.mock.calls).toEqual([['reader-test', 1800]]);
  await act(async () => jest.advanceTimersByTime(1000));
  expect(mockSavePosition).toHaveBeenCalledTimes(1);
});

it('saves pending progress when the app moves to the background', async () => {
  const appStateListener = jest.spyOn(AppState, 'addEventListener');
  await act(async () => { renderer = create(<ReaderScreen />); });
  await act(async () => renderer.root.findByType(FlatList).props.onContentSizeChange(400, 50000));
  await act(async () => renderer.root.findByType(FlatList).props.onScroll({ nativeEvent: { contentOffset: { y: 2100 } } }));
  const onAppStateChange = appStateListener.mock.calls.find(([event]) => event === 'change')![1];
  await act(async () => onAppStateChange('background'));
  expect(mockSavePosition.mock.calls).toEqual([['reader-test', 2100]]);
});

it('keeps pending progress attached to its document when the reader changes', async () => {
  await act(async () => { renderer = create(<ReaderScreen />); });
  await act(async () => renderer.root.findByType(FlatList).props.onContentSizeChange(400, 50000));
  await act(async () => renderer.root.findByType(FlatList).props.onScroll({ nativeEvent: { contentOffset: { y: 1500 } } }));

  mockContent = { ...mockContent, slug: 'reader-next' };
  mockPositions = { 'reader-next': 600 };
  await act(async () => renderer.update(<ReaderScreen />));
  expect(mockSavePosition.mock.calls).toEqual([['reader-test', 1500]]);
  await act(async () => renderer.root.findByType(FlatList).props.onContentSizeChange(400, 50000));
  expect(FlatList.prototype.scrollToOffset).toHaveBeenLastCalledWith({ animated: false, offset: 600 });
  await act(async () => renderer.root.findByType(FlatList).props.onMomentumScrollEnd({ nativeEvent: { contentOffset: { y: 900 } } }));
  expect(mockSavePosition).toHaveBeenLastCalledWith('reader-next', 900);
});
