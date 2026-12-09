import { religiousContentPlaceholder } from '@/data/religiousContent';
import type { TextParagraph } from '@/domain/types';
import type { ReaderPreferences } from '@/features/storage/useReaderPreferences';
import { stripInlineFormatting } from '@/features/content-import/import-text';

export function availableTranslationLanguages(paragraphs: readonly TextParagraph[]): ReaderPreferences['translationLanguage'][] {
  const hasTranslation = (text?: string) => Boolean(text?.trim() && text.trim() !== religiousContentPlaceholder);
  const german = paragraphs.some((paragraph) => hasTranslation(paragraph.translation_de));
  const english = paragraphs.some((paragraph) => hasTranslation(paragraph.translation_en));
  const languages: ReaderPreferences['translationLanguage'][] = [];
  if (german) languages.push('de');
  if (english) languages.push('en');
  if (german && english) languages.push('both');
  return languages;
}

export function visibleTranslations(paragraph: TextParagraph, preferences: ReaderPreferences) {
  if (!preferences.showTranslation) return [];
  const de = paragraph.translation_de.trim();
  const en = paragraph.translation_en?.trim() ?? '';
  const mode = preferences.translationLanguage;
  if (mode === 'both') return [de && { language: 'de', text: de }, en && { language: 'en', text: en }].filter((v): v is { language: string; text: string } => Boolean(v));
  const language = mode === 'en' ? (en ? 'en' : 'de') : (de ? 'de' : 'en');
  const text = language === 'de' ? de : en;
  return text ? [{ language, text }] : [];
}

export function visibleReaderParagraphs(paragraphs: TextParagraph[], preferences: ReaderPreferences) {
  return paragraphs.filter((paragraph) => isReaderParagraphVisible(paragraph, preferences));
}

export function isReaderParagraphVisible(paragraph: TextParagraph, preferences: ReaderPreferences) {
  return (preferences.showArabic && Boolean(paragraph.arabic.trim()))
    || (preferences.showTransliteration && Boolean(paragraph.transliteration.trim()))
    || visibleTranslations(paragraph, preferences).length > 0;
}

export function formatVisibleParagraphs(
  paragraphs: TextParagraph[],
  preferences: ReaderPreferences,
) {
  return paragraphs
    .map((paragraph) =>
      [
        preferences.showArabic ? paragraph.arabic : '',
        preferences.showTransliteration ? paragraph.transliteration : '',
        ...visibleTranslations(paragraph, preferences).map((item) => item.text),
      ]
        .map((value) => stripInlineFormatting(value.trim()))
        .filter(Boolean)
        .join('\n'),
    )
    .filter(Boolean)
    .join('\n\n');
}
