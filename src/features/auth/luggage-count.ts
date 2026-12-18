export const minimumLuggageCount = 0;
export const maximumLuggageCount = 50;

export function getLuggageCount(value: string, maximum = maximumLuggageCount) {
  if (!/^\d{1,2}$/.test(value)) {
    return null;
  }

  const luggageCount = Number(value);

  return Number.isInteger(luggageCount) &&
    luggageCount >= minimumLuggageCount &&
    luggageCount <= maximum
    ? luggageCount
    : null;
}

export function capLuggageDraft(value: string, maximum: number) {
  return value === '' ? value : String(Math.min(Number(value), maximum));
}
