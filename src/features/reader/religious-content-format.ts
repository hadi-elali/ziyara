import { religiousContentPlaceholder } from '@/data/religiousContent';
import type { ReligiousContent, TextParagraph } from '@/domain/types';
import type { ReaderPreferences } from '@/features/storage/useReaderPreferences';
import { stripInlineFormatting } from '@/features/content-import/import-text';

function startsWithArabicBasmala(text: string) {
  const arabic = stripInlineFormatting(text)
    .normalize('NFKC')
    .replace(/[\p{M}\p{Cf}\p{P}\sـ]/gu, '')
    .replace(/ٱ/g, 'ا')
    .replace(/ی/g, 'ي');

  return /^(?:﷽|بسماللهالرحما?نالرحيم)/u.test(arabic);
}

function startsWithTransliteratedBasmala(text: string) {
  const transliteration = text
    .normalize('NFKD')
    .replace(/[^a-z]/gi, '')
    .toLowerCase();

  return /^bismillahi?(?:al)?r+ahmani?(?:al)?r+ah(?:i|ee)mi?/.test(transliteration);
}

function hasReaderText(paragraph: TextParagraph) {
  return [paragraph.arabic, paragraph.transliteration, paragraph.translation_de, paragraph.translation_en]
    .some((value) => {
      const text = value?.trim();
      return text && text !== religiousContentPlaceholder;
    });
}

export function getReaderBasmala(content?: ReligiousContent) {
  if (!content) return;

  const { paragraphs } = content;
  const firstText = paragraphs.findIndex((paragraph) =>
    (!paragraph.kind || paragraph.kind === 'text') && hasReaderText(paragraph),
  );
  const firstReaderBlock = firstText === -1 ? paragraphs.findIndex(hasReaderText) : firstText;
  if (firstReaderBlock === -1) return;

  const firstArabic = paragraphs.findIndex(({ arabic }) => /[\p{Script=Arabic}﷽]/u.test(arabic));
  if (firstArabic !== -1 && startsWithArabicBasmala(paragraphs[firstArabic].arabic)) return;

  const insertAt = firstArabic === -1 ? firstReaderBlock : Math.min(firstArabic, firstReaderBlock);
  const existing = paragraphs.slice(0, insertAt + 1).findIndex(({ arabic, transliteration }) =>
    !arabic.trim() && startsWithTransliteratedBasmala(transliteration),
  );

  return existing === -1 ? { index: insertAt, isExisting: false } : { index: existing, isExisting: true };
}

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
