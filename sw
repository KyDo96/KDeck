const CACHE_NAME = 'kdeck-v1';
const ASSETS = [
  'index.html',
  'flipcard.mp3',
  'manifest.json'
];

// Cài đặt và lưu trữ tài nguyên
self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => {
      return cache.addAll(ASSETS);
    })
  );
});

// Phản hồi yêu cầu khi offline
self.addEventListener('fetch', (event) => {
  event.respondWith(
    caches.match(event.request).then((response) => {
      return response || fetch(event.request);
    })
  );
});