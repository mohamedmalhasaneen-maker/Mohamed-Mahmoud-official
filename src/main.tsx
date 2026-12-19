import {StrictMode} from 'react';
import {createRoot} from 'react-dom/client';
import App from './App.tsx';
import './index.css';

const LEGACY_CACHES = ['studio-static-cache', 'studio-data-cache', 'studio-images-cache'];
const PRELOAD_RELOAD_KEY = 'mm-studio-preload-reloaded';

if (typeof window !== 'undefined') {
  if (import.meta.env.DEV && 'serviceWorker' in navigator) {
    navigator.serviceWorker
      .getRegistrations()
      .then((registrations) => {
        for (const registration of registrations) {
          void registration.unregister();
        }
      })
      .catch(() => {});

    if ('caches' in window) {
      caches
        .keys()
        .then((keys) => {
          for (const key of keys) {
            if (key.includes('workbox') || key.includes('studio-')) {
              void caches.delete(key);
            }
          }
        })
        .catch(() => {});
    }
  } else if ('caches' in window) {
    caches
      .keys()
      .then((keys) => {
        for (const key of keys) {
          if (LEGACY_CACHES.includes(key)) {
            void caches.delete(key);
          }
        }
      })
      .catch(() => {});
  }

  window.addEventListener('vite:preloadError', (event) => {
    try {
      const alreadyReloaded = window.sessionStorage.getItem(PRELOAD_RELOAD_KEY);
      if (!alreadyReloaded) {
        event.preventDefault();
        window.sessionStorage.setItem(PRELOAD_RELOAD_KEY, '1');
        window.location.reload();
      }
    } catch {
      // Ignore storage access errors
    }
  });
}

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <App />
  </StrictMode>,
);

if (typeof window !== 'undefined') {
  try {
    window.sessionStorage.removeItem(PRELOAD_RELOAD_KEY);
  } catch {
    // Ignore storage access errors
  }
}
