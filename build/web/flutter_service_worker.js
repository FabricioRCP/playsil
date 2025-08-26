'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "6f3c238b9ed755d5a6c02329a2414ee2",
"assets/AssetManifest.bin.json": "8caf96ba6d8c33dca26738483da7b60a",
"assets/AssetManifest.json": "a111c8b2107509e92807273553e15f84",
"assets/assets/fonts/gilroy/Gilroy-Bold.otf": "0f6e082f42f5247d82c3ade9c2a8f928",
"assets/assets/fonts/gilroy/Gilroy-Regular.ttf": "31ff7c1a62a300dbbf9656b4ba14a0d5",
"assets/assets/fonts/gilroy/Gilroy-SemiBold.ttf": "a5cf732b15078843b237bd58f3ed44cd",
"assets/assets/icons/account_icons/candado.svg": "d76c8967f47d5e1b4e1cf36fa62b9bc8",
"assets/assets/icons/account_icons/donacion.svg": "210fdb50b1ca268670afcb79ba5b51b7",
"assets/assets/icons/account_icons/equipo.svg": "f51e50290635818b0a4e343db7312c6a",
"assets/assets/icons/account_icons/preguntas.svg": "5da400cfaccfad284144f295ad7a0772",
"assets/assets/icons/navigator_icons/account_icon.svg": "69fe41e938bee646d8c8fc01b9d175fd",
"assets/assets/icons/navigator_icons/home_icon.svg": "cb75e023c31d17bc5df7c172f3aea3a8",
"assets/assets/icons/navigator_icons/profile_icon.svg": "9fd5785d6e465de8bb9243b51beabe84",
"assets/assets/icons/navigator_icons/store_icon.svg": "63b479c2169b12c37db4f82c46a95425",
"assets/assets/icons/others/estrella_icon.svg": "6efa3383723ca57687040d7042442191",
"assets/assets/icons/others/mando_icon.svg": "c49f967e506b7f3113e94570ed7c6461",
"assets/assets/icons/others/salir_icon.svg": "df75beca9170c82154db76713e6b58e9",
"assets/assets/icons/others/temporizador_icon.svg": "c0c7f4fbd04b8f2d09320ce6e303cdf7",
"assets/assets/icons/others/trofeo_icon.svg": "cd5cb47a3f1bbf9130d1c8eee9eaa801",
"assets/assets/icons/splash_screen_icon.svg": "6afaa551319a16592f151d733153b3a7",
"assets/assets/images/buttons/corazon.png": "bbf65a730b16316f43bb9ab8b0da96cb",
"assets/assets/images/buttons/moneda.png": "744fbfe42f5c5f55ce757df4859546cc",
"assets/assets/images/home_images/1.png": "cd48f45b2a9ff6b9a4ded3436625466c",
"assets/assets/images/home_images/2.png": "fab0ac082fca1c8e71445a6ec261bb36",
"assets/assets/images/home_images/3.png": "d17ad90006855d082846689437b1c976",
"assets/assets/images/perfil_cat.png": "68acb5be5a89d27e69aa6ad13abe2860",
"assets/assets/images/preguntas/cuy.png": "e2efc6ba1552dcfe764ab104032a5159",
"assets/assets/images/preguntas/plaza.png": "e8714c832c9e080186c6743d6a1f15d5",
"assets/FontManifest.json": "7d322c4e0e1795469484081edaadb85e",
"assets/fonts/MaterialIcons-Regular.otf": "adeec6472b21e74ee358ac28c5fd6d9f",
"assets/NOTICES": "82231832131638b695afe6ff38438b05",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "e986ebe42ef785b27164c36a9abc7818",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"canvaskit/canvaskit.js": "66177750aff65a66cb07bb44b8c6422b",
"canvaskit/canvaskit.js.symbols": "48c83a2ce573d9692e8d970e288d75f7",
"canvaskit/canvaskit.wasm": "1f237a213d7370cf95f443d896176460",
"canvaskit/chromium/canvaskit.js": "671c6b4f8fcc199dcc551c7bb125f239",
"canvaskit/chromium/canvaskit.js.symbols": "a012ed99ccba193cf96bb2643003f6fc",
"canvaskit/chromium/canvaskit.wasm": "b1ac05b29c127d86df4bcfbf50dd902a",
"canvaskit/skwasm.js": "694fda5704053957c2594de355805228",
"canvaskit/skwasm.js.symbols": "262f4827a1317abb59d71d6c587a93e2",
"canvaskit/skwasm.wasm": "9f0c0c02b82a910d12ce0543ec130e60",
"canvaskit/skwasm.worker.js": "89990e8c92bcb123999aa81f7e203b1c",
"favicon.png": "9b1b8d37557e08ba1d588ae1b00491d1",
"flutter.js": "f393d3c16b631f36852323de8e583132",
"flutter_bootstrap.js": "64f512225a16a5af1f90cdc800cce169",
"icons/Icon-192.png": "b243046dc00bc1fed8f9840e11d1bb40",
"icons/Icon-512.png": "a6fdbbb17f9e9ef0bf8426c7c3a45c8c",
"icons/Icon-maskable-192.png": "b243046dc00bc1fed8f9840e11d1bb40",
"icons/Icon-maskable-512.png": "a6fdbbb17f9e9ef0bf8426c7c3a45c8c",
"index.html": "a97257ce2f5814e4c87b235a048d3e28",
"/": "a97257ce2f5814e4c87b235a048d3e28",
"main.dart.js": "a82d60b968254fc2e60ca35d2d34b71c",
"manifest.json": "452c88fb909db209cbcc83c866884252",
"version.json": "869a7955e24194d239f2e3d83536f139"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
