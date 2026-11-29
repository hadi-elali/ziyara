import { afterEach, beforeAll, expect, it, jest } from '@jest/globals';
import { Platform, StyleSheet, Text, UIManager } from 'react-native';
import { act, create, type ReactTestRenderer } from 'react-test-renderer';
import { EnrichedMarkdownText } from 'react-native-enriched-markdown';

import { FormattedReaderText } from './FormattedReaderText';

jest.mock('@/global.css', () => ({}));
jest.mock('react-native-enriched-markdown', () => ({ EnrichedMarkdownText: () => null }));
jest.mock('@/hooks/use-theme', () => ({ useTheme: () => ({
  text: '#111111', textSecondary: '#555555', accent: '#006655', accentSoft: '#eeeeee',
}) }));

let renderer: ReactTestRenderer | undefined;
beforeAll(() => { (globalThis as { IS_REACT_ACT_ENVIRONMENT?: boolean }).IS_REACT_ACT_ENVIRONMENT = true; });
afterEach(async () => {
  await act(async () => renderer?.unmount());
  jest.restoreAllMocks();
});

it.each(['android', 'ios'] as const)('renders the actual reader text on %s if the native Markdown view is missing', async (os) => {
  jest.replaceProperty(Platform, 'OS', os);
  jest.spyOn(UIManager, 'hasViewManagerConfig').mockReturnValue(false);
  await act(async () => {
    renderer = create(<>
      <FormattedReaderText arabic text="نص تجريبي" fontSize={28} lineHeight={46} />
      <FormattedReaderText italic text={'latin `sample`'} />
      <FormattedReaderText text="**English sample**" />
    </>);
  });
  const nodes = renderer!.root.findAllByType(Text);
  const strings = nodes.map((node) => node.props.children).filter((value) => typeof value === 'string');
  expect(strings).toEqual(expect.arrayContaining(['نص تجريبي', 'latin `sample`', 'English sample']));
  expect(nodes.some((node) => StyleSheet.flatten(node.props.style)?.writingDirection === 'rtl')).toBe(true);
  expect(renderer!.root.findAllByType(EnrichedMarkdownText)).toHaveLength(0);
});

it.each(['android', 'ios'] as const)('keeps the registered native renderer on %s', async (os) => {
  jest.replaceProperty(Platform, 'OS', os);
  const registered = jest.spyOn(UIManager, 'hasViewManagerConfig').mockImplementation((name) => name === 'EnrichedMarkdownText');
  await act(async () => { renderer = create(<FormattedReaderText text="English sample" />); });
  expect(registered).toHaveBeenCalledWith('EnrichedMarkdownText');
  expect(renderer!.root.findByType(EnrichedMarkdownText).props.markdown).toBe('English sample');
});
