import { useCallback, useEffect, useRef } from 'react';
import { AppState, type FlatList, type NativeScrollEvent, type NativeSyntheticEvent } from 'react-native';

import type { TextParagraph } from '@/domain/types';
import { useReadingPosition } from '@/features/storage/useReadingPosition';

type ScrollEvent = NativeSyntheticEvent<NativeScrollEvent>;

export function useReaderScrollPosition(slug: string | undefined) {
  const { loaded, positions, saveReadingPosition } = useReadingPosition();
  const listRef = useRef<FlatList<TextParagraph>>(null);
  const restoredSlugRef = useRef<string | null>(null);
  const pendingPositionRef = useRef<{ slug: string; offset: number } | null>(null);
  const saveTimeoutRef = useRef<ReturnType<typeof setTimeout> | null>(null);
  const initialPosition = slug ? (positions[slug] ?? 0) : 0;

  const flushReadingPosition = useCallback(() => {
    if (saveTimeoutRef.current !== null) {
      clearTimeout(saveTimeoutRef.current);
      saveTimeoutRef.current = null;
    }

    const pending = pendingPositionRef.current;
    pendingPositionRef.current = null;
    if (pending) {
      saveReadingPosition(pending.slug, pending.offset);
    }
  }, [saveReadingPosition]);

  const restoreReadingPosition = useCallback(() => {
    if (!slug || !loaded || restoredSlugRef.current === slug || !listRef.current) {
      return;
    }

    restoredSlugRef.current = slug;
    listRef.current.scrollToOffset({ animated: false, offset: initialPosition });
  }, [initialPosition, loaded, slug]);

  useEffect(() => {
    const restoreTimeout = setTimeout(restoreReadingPosition, 0);
    return () => clearTimeout(restoreTimeout);
  }, [restoreReadingPosition]);

  // Keep per-frame offsets out of React state and AsyncStorage. Save after a
  // pause, and flush the latest offset before leaving or suspending the reader.
  const onScroll = useCallback((event: ScrollEvent) => {
    if (!slug || restoredSlugRef.current !== slug) {
      return;
    }

    const offset = event.nativeEvent.contentOffset.y;
    if (!Number.isFinite(offset)) {
      return;
    }

    pendingPositionRef.current = { slug, offset: Math.max(0, offset) };
    if (saveTimeoutRef.current !== null) {
      clearTimeout(saveTimeoutRef.current);
    }
    saveTimeoutRef.current = setTimeout(flushReadingPosition, 500);
  }, [flushReadingPosition, slug]);

  const onScrollEnd = useCallback((event: ScrollEvent) => {
    onScroll(event);
    flushReadingPosition();
  }, [flushReadingPosition, onScroll]);

  useEffect(() => () => {
    if (restoredSlugRef.current === slug) {
      restoredSlugRef.current = null;
    }
    flushReadingPosition();
  }, [flushReadingPosition, slug]);

  useEffect(() => {
    const subscription = AppState.addEventListener('change', (state) => {
      if (state !== 'active') {
        flushReadingPosition();
      }
    });
    return () => subscription.remove();
  }, [flushReadingPosition]);

  return { listRef, onScroll, onScrollEnd, restoreReadingPosition };
}
