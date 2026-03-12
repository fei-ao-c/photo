const CACHE_NAME = 'photo-optimizer-v2';
const ASSETS_TO_CACHE = [
    './',
    './index.html',
    './manifest.json',
    './sw.js'
];

// Install event - cache assets
self.addEventListener('install', (event) => {
    console.log('[SW] Installing Service Worker...');
    event.waitUntil(
        caches.open(CACHE_NAME)
            .then((cache) => {
                console.log('[SW] Caching app assets');
                return cache.addAll(ASSETS_TO_CACHE);
            })
            .then(() => {
                console.log('[SW] Skip waiting');
                return self.skipWaiting();
            })
    );
});

// Activate event - clean up old caches
self.addEventListener('activate', (event) => {
    console.log('[SW] Activating Service Worker...');
    event.waitUntil(
        caches.keys()
            .then((cacheNames) => {
                return Promise.all(
                    cacheNames
                        .filter((name) => name !== CACHE_NAME)
                        .map((name) => {
                            console.log('[SW] Deleting old cache:', name);
                            return caches.delete(name);
                        })
                );
            })
            .then(() => {
                console.log('[SW] Claiming clients');
                return self.clients.claim();
            })
    );
});

// Fetch event - serve from cache, fallback to network
self.addEventListener('fetch', (event) => {
    // Skip non-GET requests
    if (event.request.method !== 'GET') return;
    
    // Skip chrome-extension and other non-http(s) requests
    const url = new URL(event.request.url);
    if (url.protocol !== 'http:' && url.protocol !== 'https:') return;
    
    event.respondWith(
        caches.match(event.request)
            .then((cachedResponse) => {
                if (cachedResponse) {
                    // 返回缓存的同时，在后台更新缓存
                    fetchAndCache(event.request);
                    return cachedResponse;
                }
                
                // 没有缓存，从网络获取
                return fetchAndCache(event.request);
            })
            .catch(() => {
                // 网络失败，返回离线页面
                if (event.request.mode === 'navigate') {
                    return caches.match('./index.html');
                }
                return new Response('离线状态', { status: 503 });
            })
    );
});

// 从网络获取并缓存
function fetchAndCache(request) {
    return fetch(request)
        .then((response) => {
            // 检查响应是否有效
            if (!response || response.status !== 200) {
                return response;
            }
            
            // 克隆响应并缓存
            const responseToCache = response.clone();
            caches.open(CACHE_NAME)
                .then((cache) => {
                    cache.put(request, responseToCache);
                });
            
            return response;
        });
}

// Handle messages from the app
self.addEventListener('message', (event) => {
    if (event.data && event.data.type === 'SKIP_WAITING') {
        self.skipWaiting();
    }
});

// 后台同步（如果支持）
self.addEventListener('sync', (event) => {
    console.log('[SW] Background sync:', event.tag);
});

// 推送通知（如果需要）
self.addEventListener('push', (event) => {
    if (event.data) {
        const data = event.data.json();
        const options = {
            body: data.body || 'Photo Optimizer Pro',
            icon: 'data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 192 192"><rect fill="%236366f1" width="192" height="192" rx="40"/><text x="96" y="130" font-size="100" text-anchor="middle">🖼️</text></svg>',
            badge: 'data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 192 192"><rect fill="%236366f1" width="192" height="192" rx="40"/><text x="96" y="130" font-size="100" text-anchor="middle">🖼️</text></svg>'
        };
        event.waitUntil(
            self.registration.showNotification(data.title || 'Photo Optimizer Pro', options)
        );
    }
});
