import { beforeAll, expect, it, jest } from '@jest/globals';
import { router } from 'expo-router';
import { Children, isValidElement } from 'react';
import { ScrollView } from 'react-native';
import { act, create, type ReactTestRenderer } from 'react-test-renderer';

import { CityBiographies } from './CityBiographies';

jest.mock('@/global.css', () => ({}));
jest.mock('expo-router', () => ({ router: { push: jest.fn() } }));
jest.mock('@/features/i18n/i18n', () => ({
  useI18n: () => ({ language: 'de', t: (key: string) => key }),
}));

beforeAll(() => {
  (globalThis as { IS_REACT_ACT_ENVIRONMENT?: boolean }).IS_REACT_ACT_ENVIRONMENT = true;
});

it.each([
  ['Najaf', ['imam-ali']],
  ['Karbala', ['imam-hussain']],
  ['Kadhimayn', ['imam-musa-al-kadhim', 'imam-muhammad-al-jawad']],
  ['Samarra', ['imam-ali-al-hadi', 'imam-hasan-al-askari']],
])('opens the matching biographies from a horizontal row in %s', async (city, slugs) => {
  let renderer!: ReactTestRenderer;
  await act(async () => { renderer = create(<CityBiographies city={city} />); });

  const row = renderer.root.findByType(ScrollView);
  expect(row.props.horizontal).toBe(true);
  const cards = Children.toArray(row.props.children).filter(isValidElement<{ onPress: () => void }>);
  expect(cards).toHaveLength(slugs.length);

  cards.forEach((card, index) => {
    card.props.onPress();
    expect(router.push).toHaveBeenLastCalledWith(`/biography/${slugs[index]}`);
  });

  await act(async () => renderer.unmount());
});

it('omits the section in a city without biographies', async () => {
  let renderer!: ReactTestRenderer;
  await act(async () => { renderer = create(<CityBiographies city="Kufa" />); });
  expect(renderer.toJSON()).toBeNull();
  await act(async () => renderer.unmount());
});
