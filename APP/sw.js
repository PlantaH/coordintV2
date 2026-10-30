const CACHE_NAME = 'coordint-v2'; // Incrementamos versión de caché
const ASSETS = [
  './estilos.css',
  './manifest.json',
  './pwa-init.js',
  './geo-tracker.js',
  'https://coordint.hql.com.ar/dist/img/logo.gif?v=0.0.3'
];

self.addEventListener('install', (e) => {
  e.waitUntil(
    caches.open(CACHE_NAME).then((cache) => cache.addAll(ASSETS))
  );
  self.skipWaiting();
});

 

self.addEventListener('activate', (e) => {
  e.waitUntil(
    caches.keys().then((keys) => {
      return Promise.all(
        keys.filter((key) => key !== CACHE_NAME).map((key) => caches.delete(key))
      );
    })
  );
  self.clients.claim();
});

self.addEventListener('fetch', (e) => {
  // Estrategia Network First con respaldo en Cache para vistas estáticas
  e.respondWith(
    fetch(e.request).catch(() => caches.match(e.request))
  );
});