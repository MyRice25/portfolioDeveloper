'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "3a8f5404c0d5d85f2ffa1b8ccb6f87d4",
"assets/AssetManifest.bin.json": "23f19888e9a20c49efe331686f7ababc",
"assets/AssetManifest.json": "e23f7d0188c3d6bf88bdcd17b8f1bd2b",
"assets/assets/icons/androidstudio.png": "bf1c8f94d89eb777a9c308462b618c2b",
"assets/assets/icons/firebase.png": "6f173ff7d48ca94d590b9c1b50a0ca06",
"assets/assets/icons/flutter.jpg": "7391fa99dce2a5f676d5f5750c963892",
"assets/assets/icons/git.png": "142ae17acb21f7562fe7c6f6755dad16",
"assets/assets/icons/java.png": "22275ccb596e6dccc02c9194dd239f71",
"assets/assets/icons/javascript.png": "964138c31d5015612e6cd7d5615cb6da",
"assets/assets/icons/jetbrains.png": "7ea133f96295b6428a7dc725f9c86943",
"assets/assets/icons/kotlin.png": "6b99f1a349f566d794351e97165dc9f5",
"assets/assets/icons/php.png": "912def7e9c2666de8cf7e9597fd3d3e6",
"assets/assets/icons/react.png": "30484048f2f5c95e56b81dc399a5a151",
"assets/assets/icons/sqlite.png": "0f433d3f8e899e0c6f8ee9422b8298e0",
"assets/assets/icons/visualstudiocode.png": "2c6cab2c377495628edb3c5eccb52780",
"assets/assets/icons/webstorm.png": "4374c7e26f83d856bb27ba48409f437e",
"assets/assets/images/avatar.png": "25b6acc72913af093c267b3c50312d47",
"assets/assets/images/background1.jpg": "6c712a3b008513521cf03f8194ae7d2c",
"assets/assets/images/background2.jpg": "d3e89276bae1b5a5a2b3cfa580838da8",
"assets/assets/images/food1.jpg": "1eebc87e4e0c23bc94bff7b4e9b0d689",
"assets/assets/images/food2.png": "f79c09fc2da0d9db8707840ccaa09ed7",
"assets/assets/images/food3.png": "67db79ea5e32123bb27a57e43a0cf026",
"assets/assets/images/foodproj.png": "d3a8430576f155db5247b23a45d36a73",
"assets/assets/images/ic_menu.png": "02663b07bdba02c85b8a2c1f8337a288",
"assets/assets/images/logo.png": "38c264deee199baba7e124bb12feae4e",
"assets/assets/images/mobile.jpg": "770402351c2ce656cc39730d60fdb4ef",
"assets/assets/images/mobile1.png": "83d8d2df83074fd345494c3804c342dc",
"assets/assets/images/mobile2.png": "60c03490d8c3057a7f9cdcb2cf37dddf",
"assets/assets/images/mobile3.png": "71b0e4c0fcaac0e7724a66b8dec5415c",
"assets/assets/images/mobile4.jpg": "f087dc124c84be51a8a9880d30f1a780",
"assets/assets/images/mobile5.jpg": "814a19fb6195e759d7330db2fff64f04",
"assets/assets/images/mobile6.png": "4986b99dd816f0cbc917ac7d2d7e0526",
"assets/assets/images/mobileprogram.jpg": "07f4967ec14cc761794b993266be3afb",
"assets/assets/images/music1.png": "fdfe2178249f082c5c584989161474e0",
"assets/assets/images/music2.png": "675f6ac695821a102626ef671bf9f1ba",
"assets/assets/images/music3.png": "992710bfed10bdde31e458ebbe8d5b3d",
"assets/assets/images/musicproj.png": "a66d575366c3eeace1d56a4af4bf4051",
"assets/assets/images/optimize.jpg": "e1bc134cfaf22e1db8b9012c57aaed49",
"assets/assets/images/security.png": "1a73ce0a95e95a7144b8a276f0922733",
"assets/assets/images/star.png": "49cf8c9a3c06dd92caa127b41dfba008",
"assets/assets/images/store1.png": "9a3cdc68a7792a3072b69559b28da138",
"assets/assets/images/store2.png": "6a9a636e8b5f1c1e4653c563e554250d",
"assets/assets/images/store3.png": "6cc0e6f1c78e82cebc0006d8908b9878",
"assets/assets/images/storeproj.png": "e3203dbf022b0d5fbe3d7d98300eb540",
"assets/assets/images/ticket1.png": "c07b15c81b1a4c926fd76a5b201bacd3",
"assets/assets/images/ticket2.png": "09b2cebdcd0d1eef9f2868bb30705b47",
"assets/assets/images/ticket3.png": "8a2521632c9430019b1d52a984e95131",
"assets/assets/images/ticketproj.png": "b35691fcf0bc4d10c7e8725e44a3d61c",
"assets/assets/images/UIFlutter.png": "001bc257534c42677b6c07ada860f441",
"assets/FontManifest.json": "5a32d4310a6f5d9a6b651e75ba0d7372",
"assets/fonts/MaterialIcons-Regular.otf": "e767197e3ccc7ce9164f2b9cb368b9f0",
"assets/NOTICES": "c11a1e5556a2868ea71b3d08b50df45f",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/packages/font_awesome_flutter/lib/fonts/fa-brands-400.ttf": "9def47fb22868073f86040166d4bd66c",
"assets/packages/font_awesome_flutter/lib/fonts/fa-regular-400.ttf": "3ca5dc7621921b901d513cc1ce23788c",
"assets/packages/font_awesome_flutter/lib/fonts/fa-solid-900.ttf": "03884bce4fbbae878004a3635a52ac65",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"canvaskit/canvaskit.js": "86e461cf471c1640fd2b461ece4589df",
"canvaskit/canvaskit.js.symbols": "68eb703b9a609baef8ee0e413b442f33",
"canvaskit/canvaskit.wasm": "efeeba7dcc952dae57870d4df3111fad",
"canvaskit/chromium/canvaskit.js": "34beda9f39eb7d992d46125ca868dc61",
"canvaskit/chromium/canvaskit.js.symbols": "5a23598a2a8efd18ec3b60de5d28af8f",
"canvaskit/chromium/canvaskit.wasm": "64a386c87532ae52ae041d18a32a3635",
"canvaskit/skwasm.js": "f2ad9363618c5f62e813740099a80e63",
"canvaskit/skwasm.js.symbols": "80806576fa1056b43dd6d0b445b4b6f7",
"canvaskit/skwasm.wasm": "f0dfd99007f989368db17c9abeed5a49",
"canvaskit/skwasm_st.js": "d1326ceef381ad382ab492ba5d96f04d",
"canvaskit/skwasm_st.js.symbols": "c7e7aac7cd8b612defd62b43e3050bdd",
"canvaskit/skwasm_st.wasm": "56c3973560dfcbf28ce47cebe40f3206",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "76f08d47ff9f5715220992f993002504",
"flutter_bootstrap.js": "7c974dee3034ec7475f6044856664ef9",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "2568846f752cf56eb63c6bf19daaaca2",
"/": "2568846f752cf56eb63c6bf19daaaca2",
"main.dart.js": "10d1c2e5905a310100ee3b55877f8044",
"manifest.json": "33c4a99cdebcffa5dc407c5bf785a138",
"version.json": "0635c7832465547573181231437e540b"};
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
