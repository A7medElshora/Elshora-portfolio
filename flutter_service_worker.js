'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"assets/AssetManifest.bin": "4e944103aa3529bf53523d834f9d495c",
"assets/AssetManifest.bin.json": "8953d5ddcdd495b7803253fbd67c5757",
"assets/AssetManifest.json": "54ebf8a5fcc6055a3aa0b7ad7e996a98",
"assets/assets/images/aboEl3zayem%2520(1).png": "ab48c5bb81c012f24fe150ec9286427e",
"assets/assets/images/aboEl3zayem%2520(2).png": "db8229035e61dfc74e23cf00fed3fd7c",
"assets/assets/images/aboEl3zayem%2520(3).png": "3b07fafb1c61cff6fbd498911677ee46",
"assets/assets/images/aboEl3zayem%2520(4).png": "39cc4de1acbea1677b87be3322d21ebc",
"assets/assets/images/aboEl3zayem%2520(5).png": "fcd51935ae75cb00e7de035863931bcd",
"assets/assets/images/aboEl3zayem%2520(6).png": "4da77f87d6f47f74b60ebdce200e5e25",
"assets/assets/images/aboEl3zayem%2520(7).png": "82f3389d0ffd8d3bad0299c66f3e6820",
"assets/assets/images/babyhub.png": "226cec10a9815f6d18da6d94cc90c55a",
"assets/assets/images/doctory%2520(1).png": "550101e43811aea442f597a14144beac",
"assets/assets/images/doctory%2520(2).png": "9b8ecd216565b4581d2488e97da9cc6b",
"assets/assets/images/doctory%2520(3).png": "b053155794febfe1b61def0854bbd730",
"assets/assets/images/doctory%2520(4).png": "d8e9c23aafa530ed06d7feb13fa7e136",
"assets/assets/images/egyHealth%2520(1).png": "3994593eb6c80a380e626f8f52540ce2",
"assets/assets/images/egyHealth%2520(2).png": "e6c3108bca98083a49743ad968a06395",
"assets/assets/images/egyHealth%2520(3).png": "3ddae0a5c26909d0c0f23f1f836ad355",
"assets/assets/images/egyHealth%2520(4).png": "524f8adf115070d2e35ccc7f2bd84fae",
"assets/assets/images/egyHealth%2520(5).png": "74687d6c7696c156a8d73b44ff3f57ee",
"assets/assets/images/egyHealth%2520(6).png": "60cee903ee6402af80bac3e2923245d5",
"assets/assets/images/egyHealth%2520(7).png": "fe86101821e0ab58e1dc177bd364e3dd",
"assets/assets/images/elghareb%2520(1).png": "dc30efcce16bd6c1707a7a5e0b279f81",
"assets/assets/images/elghareb%2520(2).png": "eeb96591ef77e098a42bec7baf87fcfe",
"assets/assets/images/elghareb%2520(3).png": "856b282346e1c9d3301a8ee45e1684cd",
"assets/assets/images/elghareb%2520(4).png": "5d79e4a98d93259c7a1afdb931cbafdf",
"assets/assets/images/elghareb%2520(5).png": "957b8477619e9e8bf312589721d9e368",
"assets/assets/images/elghareb%2520(6).png": "6056449cebc4c9dccf7a08d5957e46f9",
"assets/assets/images/elghareb%2520(7).png": "5ace9b25c80e5426f27e4f13f501baef",
"assets/assets/images/elghareb%2520(8).png": "cd01faa2df45cd597e2d766660d11965",
"assets/assets/images/facebook.png": "8c89ef8ab45d47ae9a954822532889f7",
"assets/assets/images/fentie%2520(1).png": "10ac15f62ca80db70ced25b7c803ddb7",
"assets/assets/images/fentie%2520(2).png": "3d117d79bf0690cda25b9ebe0d844722",
"assets/assets/images/fentie%2520(3).png": "820297c1fda8bb145effaad0463d0a92",
"assets/assets/images/fentie%2520(4).png": "62a41c7befccda6923b66ed485b56a92",
"assets/assets/images/fentie%2520(5).png": "048ae9ded5b6078370c2d49b21e137d9",
"assets/assets/images/fentie%2520(6).png": "4c4aedd6f5c8898cbb4ff3acc5e5a6e1",
"assets/assets/images/github.png": "3d4c7482f267f5accbb7461766f3f790",
"assets/assets/images/instagram.png": "5c570427ee23f69853d28aec805eee79",
"assets/assets/images/linkedin.png": "75d2ca104a1903bc305fa6eed718012d",
"assets/assets/images/m3ahed_%2520(1).png": "a10f37ec18a7c05e3bd1a52684b1f038",
"assets/assets/images/m3ahed_%2520(2).png": "1335e2ec52f02e712466a35f0a62f6ee",
"assets/assets/images/m3ahed_%2520(3).png": "8ac11ff5d817f7c27f56ab099efc518a",
"assets/assets/images/m3ahed_%2520(4).png": "1b473d129ae3bf47620ca098189abd55",
"assets/assets/images/m3ahed_%2520(5).png": "8919838706c96f1ca80a0c3bc11021ea",
"assets/assets/images/mahmoudEid%2520(1).png": "20de9fd878170191ff7dcaa0db236982",
"assets/assets/images/mahmoudEid%2520(2).png": "2e05e5c42ee61af790bc00d06b3499e0",
"assets/assets/images/mahmoudEid%2520(3).png": "8024bbb0d511dc7550a0ac18c51c6083",
"assets/assets/images/mahmoudEid%2520(4).png": "85309c65b33c16f411a1a54eeb87fc3f",
"assets/assets/images/mahmoudEid%2520(5).png": "424c631f8b084836bf2b43ebb419bb27",
"assets/assets/images/mahmoudEid%2520(6).png": "2a5f20bf5ea57181cff070e50e60bf83",
"assets/assets/images/mahmoudEid%2520(7).png": "614312558c95675dbedc95866ca4eccf",
"assets/assets/images/mahmoudEid%2520(8).png": "d0bc857b1b4b3fc4837dc01ceeb1c363",
"assets/assets/images/me.jpg": "e659d65ab3d09060eaa4c6513d717f37",
"assets/assets/images/najar%2520(1).png": "23562d7fbe17ecfc72010c955e5c2d37",
"assets/assets/images/najar%2520(2).png": "4d1e386ed4f8844c37eb8305a115d7b3",
"assets/assets/images/najar%2520(3).png": "61eb1dd79c5baf1c259333ae6c798d1e",
"assets/assets/images/najar%2520(4).png": "c10de1fa5ca2a141a2b1d8b9e7e6f104",
"assets/assets/images/najar%2520(5).png": "dd70507756e1908a31341e01011e1e7a",
"assets/assets/images/najar%2520(6).png": "ff491ab992493d20cb827d3240e96efc",
"assets/assets/images/najar%2520(7).png": "81cb41595ee0372747192d60faf392ea",
"assets/assets/images/najar%2520(8).png": "60c04fe0de2a6d5fe74d7fbd08b7db08",
"assets/assets/images/najar%2520(9).png": "d8c2c050a81e956d81bf8226d1aae261",
"assets/assets/images/Screenshot_20250904_225207_com.tabibSoft.heshamOthman.baby_hub.jpg": "c83af0fc79d46b66c9e65d87f90fcec6",
"assets/assets/images/shifadoctors%2520(1).png": "45ed65a780881c3af34a684f4929e375",
"assets/assets/images/shifadoctors%2520(2).png": "edf1f57fd0bf5e10a9da461faf8d33f7",
"assets/assets/images/shifadoctors%2520(3).png": "18ad14a3749d9908128ae26b185dea47",
"assets/assets/images/shifadoctors%2520(4).png": "3f96e4497fc366e74d5c43a45c03b259",
"assets/assets/images/shifadoctors%2520(5).png": "f78230354bb37a0fc6b882066cc95307",
"assets/assets/images/shifadoctors%2520(6).png": "b7c264d5b5a7c1513184136acda7bc4c",
"assets/assets/images/shifaPatient%2520(1).png": "cfcd060aa5fb452f40cb879b9b619cca",
"assets/assets/images/shifaPatient%2520(2).png": "d24e4ce767303ea63bc794f3958ef8d0",
"assets/assets/images/shifaPatient%2520(3).png": "199aebd06bae769c1de80382d9be97a3",
"assets/assets/images/shifaPatient%2520(4).png": "efb6c60222ed16572480bffc0981dc27",
"assets/assets/images/shifaPatient%2520(5).png": "71efb5385347283b301dc77825659d42",
"assets/assets/images/shifaPatient%2520(6).png": "8687dc4dba6ba9e64e343fc6bea281be",
"assets/assets/images/shifaPatient%2520(7).png": "f6be78ee076cd039c2efc126f2a28b55",
"assets/assets/images/shifaPatient%2520(8).png": "e4e742dbaf60117dae64e23f5e5ccf8a",
"assets/assets/images/shifaPatient%2520(9).png": "82ccff561b2394f217bd0a89cb03630e",
"assets/assets/images/twitter.png": "6352d995b0c2a0f882503daa1d99a2e7",
"assets/assets/images/whatsapp.png": "5e9db47465485372889ec03358c50c29",
"assets/FontManifest.json": "c75f7af11fb9919e042ad2ee704db319",
"assets/fonts/MaterialIcons-Regular.otf": "67d1c8ba71cb76c6015184dcb7ea6a7f",
"assets/NOTICES": "2bd1a88f3e008aa4aac88879b697154b",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Brands-Regular-400.otf": "e43032688bd3cc4349e756cb20770e3c",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Free-Regular-400.otf": "96b9d4f2e582d2f9d265ffa5411b660b",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Free-Solid-900.otf": "7dded745391859846594232c76c9397e",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"canvaskit/canvaskit.js": "140ccb7d34d0a55065fbd422b843add6",
"canvaskit/canvaskit.js.symbols": "58832fbed59e00d2190aa295c4d70360",
"canvaskit/canvaskit.wasm": "07b9f5853202304d3b0749d9306573cc",
"canvaskit/chromium/canvaskit.js": "5e27aae346eee469027c80af0751d53d",
"canvaskit/chromium/canvaskit.js.symbols": "193deaca1a1424049326d4a91ad1d88d",
"canvaskit/chromium/canvaskit.wasm": "24c77e750a7fa6d474198905249ff506",
"canvaskit/skwasm.js": "1ef3ea3a0fec4569e5d531da25f34095",
"canvaskit/skwasm.js.symbols": "0088242d10d7e7d6d2649d1fe1bda7c1",
"canvaskit/skwasm.wasm": "264db41426307cfc7fa44b95a7772109",
"canvaskit/skwasm_heavy.js": "413f5b2b2d9345f37de148e2544f584f",
"canvaskit/skwasm_heavy.js.symbols": "3c01ec03b5de6d62c34e17014d1decd3",
"canvaskit/skwasm_heavy.wasm": "8034ad26ba2485dab2fd49bdd786837b",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"flutter.js": "888483df48293866f9f41d3d9274a779",
"flutter_bootstrap.js": "b7769e5f224a970b554d46a19a266eed",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "aa80b32dc99b59a92165f8b7123c45d8",
"/": "aa80b32dc99b59a92165f8b7123c45d8",
"main.dart.js": "305c42e84920b275be9158bb33f4dd03",
"manifest.json": "d5b1672746cce840d26512000b7d24b9",
"version.json": "34663217053450510384b669b1ded15e"};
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
