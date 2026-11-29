import type { ReaderSnapshot } from './published-reader-snapshot';
import { readerStorageKey } from './reader-storage-key';

async function openReaderDatabase(): Promise<IDBDatabase> {
  return new Promise((resolve, reject) => {
    const request = indexedDB.open(readerStorageKey, 1);
    request.onupgradeneeded = () => request.result.createObjectStore('catalog');
    request.onerror = () => reject(request.error);
    request.onsuccess = () => resolve(request.result);
  });
}

export async function readSnapshot(): Promise<unknown> {
  const db = await openReaderDatabase();
  try {
    return await new Promise((resolve, reject) => {
      const request = db.transaction('catalog').objectStore('catalog').get('published');
      request.onsuccess = () => resolve(request.result);
      request.onerror = () => reject(request.error);
    });
  } finally {
    db.close();
  }
}

export async function writeSnapshot(snapshot: ReaderSnapshot) {
  const db = await openReaderDatabase();
  try {
    await new Promise<void>((resolve, reject) => {
      const tx = db.transaction('catalog', 'readwrite');
      tx.oncomplete = () => resolve();
      tx.onabort = () => reject(tx.error);
      tx.objectStore('catalog').put(snapshot, 'published');
    });
  } finally {
    db.close();
  }
}
