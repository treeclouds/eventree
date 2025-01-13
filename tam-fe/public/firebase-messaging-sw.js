// Minimal service worker
self.addEventListener('install', function(event) {
  self.skipWaiting();
});

self.addEventListener('activate', function(event) {
  event.waitUntil(clients.claim());
});

// This empty service worker will prevent the 404 error
// Add Firebase configuration and messaging setup when needed
