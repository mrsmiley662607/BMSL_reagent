// Keeps the app usable offline: the page and the Excel reader are cached.
// Reagent data lives in each phone's IndexedDB; PubChem results are cached there too.
const CACHE = "bmsl-v6";
const SHELL = ["./", "index.html", "nomograph.html", "nomograph.webmanifest", "nomo-192.png", "nomo-180.png", "manifest.webmanifest", "icon-192.png", "icon-180.png",
  "https://cdnjs.cloudflare.com/ajax/libs/xlsx/0.18.5/xlsx.full.min.js"];
self.addEventListener("install", e => {
  e.waitUntil(caches.open(CACHE).then(c => Promise.allSettled(SHELL.map(u => c.add(u)))).then(() => self.skipWaiting()));
});
self.addEventListener("activate", e => {
  e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k !== CACHE).map(k => caches.delete(k)))).then(() => self.clients.claim()));
});
self.addEventListener("fetch", e => {
  const url = new URL(e.request.url);
  if (e.request.method !== "GET" || url.hostname.endsWith("pubchem.ncbi.nlm.nih.gov")) return;
  if (url.origin === location.origin) {
    // network first, so a new version shows up as soon as you are online
    e.respondWith(fetch(e.request).then(r => { const c = r.clone(); caches.open(CACHE).then(x => x.put(e.request, c)); return r; })
      .catch(() => caches.match(e.request).then(r => r || caches.match("index.html"))));
  } else {
    e.respondWith(caches.match(e.request).then(r => r || fetch(e.request).then(res => {
      const c = res.clone(); caches.open(CACHE).then(x => x.put(e.request, c)); return res; })));
  }
});
