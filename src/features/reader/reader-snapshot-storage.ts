import AsyncStorage from '@react-native-async-storage/async-storage';
import { deleteAsync, documentDirectory, readAsStringAsync, writeAsStringAsync } from 'expo-file-system/legacy';

import type { ReaderSnapshot } from './published-reader-snapshot';
import { readerStorageKey } from './reader-storage-key';

function snapshotFile(slot: string) {
  if (!documentDirectory) throw new Error('Der Gerätespeicher ist nicht verfügbar.');
  return documentDirectory + readerStorageKey + '.' + slot + '.json';
}

export async function readSnapshot(): Promise<unknown> {
  const slot = await AsyncStorage.getItem(readerStorageKey);
  if (slot !== 'a' && slot !== 'b') return undefined;
  return JSON.parse(await readAsStringAsync(snapshotFile(slot)));
}

export async function writeSnapshot(snapshot: ReaderSnapshot) {
  // Large texts live in app documents. Only switch the small pointer after the entire write succeeds.
  const active = await AsyncStorage.getItem(readerStorageKey);
  const next = active === 'a' ? 'b' : 'a';
  await writeAsStringAsync(snapshotFile(next), JSON.stringify(snapshot));
  await AsyncStorage.setItem(readerStorageKey, next);
  if (active === 'a' || active === 'b') {
    await deleteAsync(snapshotFile(active), { idempotent: true }).catch(() => undefined);
  }
}
