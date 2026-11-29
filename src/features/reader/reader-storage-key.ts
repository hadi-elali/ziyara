// Separate local/test and production catalogs even if their version numbers coincide.
export const readerStorageKey = 'ziyara.reader.v2.' +
  (process.env.EXPO_PUBLIC_SUPABASE_URL ?? '').replace(/[^a-z0-9.-]/gi, '_');
