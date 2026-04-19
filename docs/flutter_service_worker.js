'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {".git/COMMIT_EDITMSG": "47337f4220f6037e1e0b13872617a4f9",
".git/config": "41493b304e8744839cffa1357eb34513",
".git/description": "a0a7c3fff21f2aea3cfa1d0316dd816c",
".git/HEAD": "81bb6b569606dc198be8f655f0d2f4a5",
".git/hooks/applypatch-msg.sample": "ce562e08d8098926a3862fc6e7905199",
".git/hooks/commit-msg.sample": "579a3c1e12a1e74a98169175fb913012",
".git/hooks/fsmonitor-watchman.sample": "a0b2633a2c8e97501610bd3f73da66fc",
".git/hooks/post-update.sample": "2b7ea5cee3c49ff53d41e00785eb974c",
".git/hooks/pre-applypatch.sample": "054f9ffb8bfe04a599751cc757226dda",
".git/hooks/pre-commit.sample": "5029bfab85b1c39281aa9697379ea444",
".git/hooks/pre-merge-commit.sample": "39cb268e2a85d436b9eb6f47614c3cbc",
".git/hooks/pre-push.sample": "2c642152299a94e05ea26eae11993b13",
".git/hooks/pre-rebase.sample": "56e45f2bcbc8226d2b4200f7c46371bf",
".git/hooks/pre-receive.sample": "2ad18ec82c20af7b5926ed9cea6aeedd",
".git/hooks/prepare-commit-msg.sample": "2b5c047bdb474555e1787db32b2d2fc5",
".git/hooks/push-to-checkout.sample": "c7ab00c7784efeadad3ae9b228d4b4db",
".git/hooks/sendemail-validate.sample": "4d67df3a8d5c98cb8565c07e42be0b04",
".git/hooks/update.sample": "647ae13c682f7827c22f5fc08a03674e",
".git/index": "08f60c9788363ae2cf05d4d50fec8cda",
".git/info/exclude": "036208b4a1ab4a235d75c181e685e5a3",
".git/logs/HEAD": "06aac205f246b14dbe68324a1ffe8216",
".git/logs/refs/heads/sub": "06aac205f246b14dbe68324a1ffe8216",
".git/logs/refs/remotes/origin/sub": "ed0d50b250a0d7eda941203108331e70",
".git/objects/00/1134beefb899edde226a26fe1eada410c3eb33": "f8eca08b30e06d3899d04e4b928f5207",
".git/objects/00/4aea5509e4b1db8675393c94eaf630afa0dded": "5bf2db10c2f24cb6ae84b360731983c7",
".git/objects/02/1d4f3579879a4ac147edbbd8ac2d91e2bc7323": "9e9721befbee4797263ad5370cd904ff",
".git/objects/05/8508e029599b6b952442c32fbfe6e7e1bb5c02": "4c8deaeab22fb3fa3c292a8ba0f004cf",
".git/objects/05/be785be41a8ad19bf6f58f302765ef1806306b": "09f5f9f41d75ac4c11a79f96a9d62bae",
".git/objects/0c/706ed4deabd33ad789d5843d61784df17775c4": "e6274ad56933428fcc7b07c2fe8dbd45",
".git/objects/0d/2b55a965f12d30c6ad562248a94e17ab25a114": "0ff7af957b3fdedaf012353d95092b1c",
".git/objects/0d/8ce558fccce560e362ff5afbb8cde8529faabe": "01ee9790404f7fb70d12bca19fb7519c",
".git/objects/0e/b65deca3b3ff659958c208f3d5385608f9bb25": "73fa34ded70e685d0c187487d8c37f05",
".git/objects/10/a25ee07de86c6d864aa5af0182063411799bf0": "f6fa55f4534ca7360d913e374b82b38c",
".git/objects/11/3942014fd816dd4c511e952eafb8763c16241a": "c55f8002a88a95ad9f7379e394617f7a",
".git/objects/12/77e735ee71adc3f13032ec9a1635546c74e8a3": "5fbcdbde6cf484750301cb455c2b0ca0",
".git/objects/15/1579ca6a15a4f2cd207882e57455cb89ace847": "df92e4e0b3fc5e900c02463e087efd48",
".git/objects/16/5c7b61ee0456cadb1c0fc01ba9a20221e6a1b7": "aa49c4d6f80aafb3fdfd6a344f0a2eed",
".git/objects/16/fd8a1a44f1e82b4dca19f5e8a16f78a2e1cb47": "9976915b60959a30dd8340da359086d1",
".git/objects/17/4e1470bb1465e1ec6de507f41b4202e0006975": "1e290a60f148e57571eeafd2b6f639e3",
".git/objects/17/fe073466a7e9403a9790e8adf1facb3bab49c0": "f0cfd24a7a40648d6bf1ad927ce3f2bd",
".git/objects/1e/cd22bdf5bb34a30840dae304fa99f219e3b930": "9932a3dcea601c79b4e671935c51d025",
".git/objects/1e/f57d46790766d40c828d04fcb11700dd70d14f": "af6f083a07e163c1762c14e6e710ee6a",
".git/objects/20/3a3ff5cc524ede7e585dff54454bd63a1b0f36": "4b23a88a964550066839c18c1b5c461e",
".git/objects/21/b965ca89e424ff83bd20e036ee25678b6354b4": "1099a6508ca359f11bdb1f630a636ae1",
".git/objects/21/ba26e5e9e544ba2eeebd6a157b85e80ae03a4e": "a9217a13134086199751ec93bac13928",
".git/objects/26/01d436e9b0017cbf9d452963469e1f428612ee": "f1710deb7dc0f0376a771b558752c0c8",
".git/objects/29/f22f56f0c9903bf90b2a78ef505b36d89a9725": "e85914d97d264694217ae7558d414e81",
".git/objects/2d/ef847fc6a1d36fa364515c9fefd97e0d18ab74": "96ca338da502abd7a865de7ec91afe2b",
".git/objects/2e/3dac566fca4cc8e4114f8e883f96d7e19a5dbf": "40b9a1444ebc61ef462a08d38f416756",
".git/objects/32/3ba47de1bb67bd90f8535a0b93dfb63886d39d": "06f4bb10962403d634a8a40f42531eef",
".git/objects/34/36804b0067c1622ee639d1133dae42cb1b1b5d": "a52de28d38c751985a926a9f7c9082da",
".git/objects/34/b36248d77dbbf823ed7fc4cc522520e3ec5d65": "ffd5e3652ec10aa1e42127b608958021",
".git/objects/35/eebf2f7fe105eaff0a85fcdc3bf607cacc4550": "e99fbc48a5971fd0118742ab76df1113",
".git/objects/37/80876745e6becfbc18852b55a199a9a3c5efcc": "e8bb9ce8ca38a7090e042bacdda3c884",
".git/objects/39/63bf9ff2b13a7085e13c0a7e84f10dee26e6a9": "1bda3d647be3cc9f896869899869bf2e",
".git/objects/3a/17fc3e142757299862247df0243674482d77e3": "2d90e7e70439f6d4448c4717a000b0f8",
".git/objects/3c/ef8de999b6bc2481590fd4622644ec530a32b7": "c7da54c92d7fcecf823e2b0a13328096",
".git/objects/3d/af6fa28843cb8fa802e5fa08089ad89838248a": "3e0b6a4dda0cacd94677590489ec0ae7",
".git/objects/41/1f2adc86b8c99bc1f146c0e5a0bcb534f39206": "1afc1dc8179d0cbe494373746c1d5bf8",
".git/objects/41/62d4ce4f7c7873a6792d31bc5e3d3361da5579": "95e75b9f14b426fe28084a1c84a9bc35",
".git/objects/43/122b464c45a7a3610d814759a6b9bde28a6350": "4517a66323170105ce1b4d4a2aa75df4",
".git/objects/49/dee18080a1503cb25398983b03676740640311": "82ee8c1d8661ce8cc82c666d2ce7349b",
".git/objects/4a/1db4c5cd1021579e66a50808775a02c168d94a": "7d6d877b34575ea7b10ccbbe32bc2b39",
".git/objects/4b/172e86eb849cd485ac4ed2f83e724f126e223f": "b594ef7e61c54b318bc570482378b524",
".git/objects/4b/8a1d0fda338e06e2845080afd75b94952fb64a": "b97c80fba66bee052044dc1177b990b1",
".git/objects/4d/bf9da7bcce5387354fe394985b98ebae39df43": "534c022f4a0845274cbd61ff6c9c9c33",
".git/objects/4f/caa76bf79dd674efe57c6d2eda4907e33477b4": "136174a351490f143ce3b8706f480600",
".git/objects/4f/fbe6ec4693664cb4ff395edf3d949bd4607391": "2beb9ca6c799e0ff64e0ad79f9e55e69",
".git/objects/53/be1687897aa1a15db1b941d5a47b8f13d2cbfc": "9bd04d04832201e504b09fb0be26f8ce",
".git/objects/5b/dbff3ef15271aa0770e9fb96fa049393b87c20": "b66dbf66baee81736eb614b4d36a1507",
".git/objects/5f/d34c2bfddbc49a1d5b8086fc0f855d708ac05b": "8ff7000a4726958f557b8dad06368e45",
".git/objects/61/81afa883112845173241818fadd8d4c9e365f7": "021cfac2f5104b216ffa39fefba323e2",
".git/objects/63/c941d229dfc74b21d2a93ade2a984b41bc8552": "602738f4ab6858bff0503ab019a83b89",
".git/objects/64/392fe06f0be8e674d4bb9ef330063db303dbb3": "9a5fc11d9ac13b73b438f6e2dd71d72a",
".git/objects/6a/11e919382f8ed49d79a69a0f92f9bbdc060fd6": "d91bf25901ecd87105698e379f80289a",
".git/objects/6a/17bbcfb11b83868b848613c91a7e1f737747f6": "ac1d3dc3c3761704b535aa13539cd974",
".git/objects/6b/9862a1351012dc0f337c9ee5067ed3dbfbb439": "85896cd5fba127825eb58df13dfac82b",
".git/objects/6b/f67e4d4cc722b802df016a7b7cc7095a7dd51d": "e3f135b47cd198923c5e020da6d31095",
".git/objects/70/33ac671d112e2b2e604b7bd98c7c751788f231": "9c046fdac939e94f822c7878f547c275",
".git/objects/70/a6801242e1bf6d5fe3eda1b3db068bbda7a0ff": "0bbbbd9529f07e2a02e2907f75202402",
".git/objects/74/25e676a1672e71fdab05ce386e85b771d5e978": "4a1bfbe1c4c970805ee99ced5d9e48e0",
".git/objects/75/796ac3ace30d2558bb51a779df4081a4e0cabe": "623780ea255fa01d3f792ead56cb1ac2",
".git/objects/7a/6c1911dddaea52e2dbffc15e45e428ec9a9915": "f1dee6885dc6f71f357a8e825bda0286",
".git/objects/7d/6a882ed6fa6399bb2809c6958926a4cc721fab": "887ae9d3dbf032eed2a88adf5745a07b",
".git/objects/7e/8cf7fc449229dc46ec9b73cf59fab208c1f30d": "1b0dbf9bebd0a921ee522886157139b2",
".git/objects/7f/1691bd9c0cc73ec5bb55ab750fa69443fc51ca": "d5d2aa2b5fcec4afea6bfcc4d5bae668",
".git/objects/88/cfd48dff1169879ba46840804b412fe02fefd6": "e42aaae6a4cbfbc9f6326f1fa9e3380c",
".git/objects/89/e5c5f71c4229e50ac7ac255145d843dcd1da2c": "190a5335df2f885dc76f1a08d0d38eba",
".git/objects/8a/aa46ac1ae21512746f852a42ba87e4165dfdd1": "1d8820d345e38b30de033aa4b5a23e7b",
".git/objects/8a/bb0a9cd161c3c849af9d77baf7e0ddd2afdc6a": "ce6e7ebf06c4bc08299ceb3972deb8cf",
".git/objects/8b/b32ab18119fd2f1cc09bbb2fdb932dbbb41677": "042102b20b0f667c7470e329011e08a8",
".git/objects/8c/5f2dbf444919f52860cfabb5649d23212ec9df": "a52d047920a5df822d207d59878d2fdf",
".git/objects/90/0a559594b69347645b9f0076f9040d364b0664": "ce35fc496b4541b27ea7f01b563a009f",
".git/objects/94/fc35b3f61122c013a0753c35738b552768f3b0": "6f1e614c166548047dac7d06a9bbf86d",
".git/objects/96/3d62df66a15a7b582f84a9b9b930fddf80e6e0": "382be9c4ea6ba3c9a0fb282df9c346c8",
".git/objects/98/0d49437042d93ffa850a60d02cef584a35a85c": "8e18e4c1b6c83800103ff097cc222444",
".git/objects/99/e6550d65636e783599f5603b8a276763df0396": "4a38030f008dc5b218e45acd58e11e3a",
".git/objects/9b/3ef5f169177a64f91eafe11e52b58c60db3df2": "91d370e4f73d42e0a622f3e44af9e7b1",
".git/objects/9d/87da077c716eb7e1be79bed0d24c710efb049c": "bd16813e1f02dcbe365dc7dac0f93862",
".git/objects/9e/3b4630b3b8461ff43c272714e00bb47942263e": "accf36d08c0545fa02199021e5902d52",
".git/objects/ab/a8804ed54d61282f669bb031f7cebdf406eb79": "a09679601b2d8c5a3f8999f3a920bc09",
".git/objects/ae/885edfbf8ef9d57cfbf464aaa93b14dc3c8f45": "0ea99eba8b3be35541403e05c286e6c4",
".git/objects/af/cba5153eeeee04b613ebd98803eb0d4e383f78": "1cfd2d6b57139634cdf1d2a5bac5985e",
".git/objects/b0/5eb9c6ba365eb4fb9c970ad16ae24d61704efd": "41569e13b9752644f500fd8d911f919b",
".git/objects/b2/a43b5793071a9a7911ea6b7fd11d897d7bc7f0": "8221883953ceb0e3e8c3e3bbdfda8a2d",
".git/objects/b3/02485e8041eceee51f739a8c2be293917113f4": "ff97bb4261b73ae46c6d1d629bb33ad1",
".git/objects/b6/b8806f5f9d33389d53c2868e6ea1aca7445229": "b14016efdbcda10804235f3a45562bbf",
".git/objects/b7/13fadff2bf512d3f3efbd7be20360f960ec361": "adbad5ad82dbbd396c8c6b484b9b66be",
".git/objects/b7/13ff5151a565c87f4873cfe10b98f1add22320": "ed0d4ed57012eef7e8f5c0fba6364770",
".git/objects/b7/49bfef07473333cf1dd31e9eed89862a5d52aa": "36b4020dca303986cad10924774fb5dc",
".git/objects/b9/2a0d854da9a8f73216c4a0ef07a0f0a44e4373": "f62d1eb7f51165e2a6d2ef1921f976f3",
".git/objects/b9/a5235db946515de4494f860d78a2eaa61cab51": "82612443fb9da1df34a093cc5c688ea7",
".git/objects/bf/567ace3a3afd4ef7dcd979280a9bef84948d62": "6c7fbb1e36447c7be4b88fa5b6c4453a",
".git/objects/c2/9e3aaaced80dd3b0e0a97a108b9dd183c27972": "0e79feab48127b674025bef8db7444f0",
".git/objects/c4/016f7d68c0d70816a0c784867168ffa8f419e1": "fdf8b8a8484741e7a3a558ed9d22f21d",
".git/objects/c5/ded574740398b13b73f29b7b9c830270f77069": "6b34497aba20704d98814fe769f9b28c",
".git/objects/c5/ea533bcb5e73bd0272e0b458b592d99ed7fc4e": "063aa231222d7c0aa142c379de697e8a",
".git/objects/c7/19dd9e72d51e007428efd238a212187382a2a3": "327165cf54b0b71311339633e1540d4b",
".git/objects/c9/0001083aaaca4bdb455981229ab8b7091ad575": "39ea00d425e2d73d07cc614cbec937a0",
".git/objects/ca/3bba02c77c467ef18cffe2d4c857e003ad6d5d": "316e3d817e75cf7b1fd9b0226c088a43",
".git/objects/cc/ef76e6ae0e19db92e2323b04b8110bc9e79bd1": "85881b4402b84e5a7b6a39bd6fb91722",
".git/objects/ce/065756973e6f129f188fd0f44509627261a14c": "3c7078500daf22b127b480542f80b143",
".git/objects/ce/fa4340ff687b856150cbc5b29bd5666889fcdb": "23b8682b737886fae2e23692f6cce205",
".git/objects/cf/21c8d57e5866c04670d16c8196242a9245ef94": "86d8b9779d16bb3e971dd9b87a564a16",
".git/objects/d1/8aa3511040af659cd0f50f73b1f9890bc15513": "27ab2b9ee858da5517aa70a91486faa7",
".git/objects/d4/3532a2348cc9c26053ddb5802f0e5d4b8abc05": "3dad9b209346b1723bb2cc68e7e42a44",
".git/objects/d6/9c56691fbdb0b7efa65097c7cc1edac12a6d3e": "868ce37a3a78b0606713733248a2f579",
".git/objects/d7/459d6de35e3aac332e3eac7cfde233e4702630": "93c9aaba7ca7fafe1c83bea63ed87174",
".git/objects/d9/765437d1ca6c3495e2ee7bdeadcff0bf78aaed": "2463438525bc46559c98212b20d7eeca",
".git/objects/d9/b0d5bab49dbf003b020e6217593947f4421c95": "349b6e2fdebc56e86f775c1f65dded15",
".git/objects/da/1b8191050fa0a6995b3d2b59442a5ce631ee69": "e165a4cb487f139d0256ba3d65d50e16",
".git/objects/dc/237ec3de08c531fd5635b269565d84e62004ad": "dcf7d87a8ca4485be1492f1668553bc2",
".git/objects/dc/4fa625f1c9b39062e70b7e4b5b4a22e32038fb": "70432369f35b5e42cb593b86ac7b131f",
".git/objects/e3/e9ee754c75ae07cc3d19f9b8c1e656cc4946a1": "14066365125dcce5aec8eb1454f0d127",
".git/objects/e7/b6ebd420547bf0369d56d40b448c074eb6c475": "2477fce0ffc3f5e0419e68dd0a2db6ee",
".git/objects/e9/94225c71c957162e2dcc06abe8295e482f93a2": "2eed33506ed70a5848a0b06f5b754f2c",
".git/objects/eb/9b4d76e525556d5d89141648c724331630325d": "37c0954235cbe27c4d93e74fe9a578ef",
".git/objects/eb/c6d7bd805c1fb2512441f3580495d0e8e063a8": "36c68945ac6a9f8de313d22681fe32cb",
".git/objects/ec/469827a94a513c6d6876f7b8177ee337f98f18": "8c568b92e6ad1187f0dffc9013a1e12e",
".git/objects/ed/a202c266e2d00c3f21526ee7143ec1dd79221e": "571754d56b2802e4350a3610866dec9e",
".git/objects/ed/b55d4deb8363b6afa65df71d1f9fd8c7787f22": "886ebb77561ff26a755e09883903891d",
".git/objects/ed/d990a6b4a972cc2a0a4df30efc171244d37fe2": "404db3c3f07afc16a33b1b586b253d95",
".git/objects/ef/e74d3068c8f7b0a10b6449c2e99162c3f43509": "b4b02d7833e91f2062d5946c10dc28c1",
".git/objects/f2/04823a42f2d890f945f70d88b8e2d921c6ae26": "6b47f314ffc35cf6a1ced3208ecc857d",
".git/objects/f4/c0f3051dbfcefd1d79c2f52a64b00da881aaa4": "60c89492ee05db78742a6278ef7212b2",
".git/objects/f5/72b90ef57ee79b82dd846c6871359a7cb10404": "e68f5265f0bb82d792ff536dcb99d803",
".git/objects/f7/effea1d362e000631373e63debce3bf122ddae": "ed3af30b855c4a76a4af2396c8df2da2",
".git/objects/fb/721d3e4c667b0b5b80154d52688fcd8c737d12": "272410970e4675b2e606406ac59931e1",
".git/objects/fc/a9a74b7f03bc53d45a3caa598b8a306a5e8a9b": "12d2b6330246aa1a66e65177c7a97d32",
".git/objects/fe/2a5f5fcc79e82d088b7ae3d53b940e1a922c7e": "493dabeb4b50e77b5731f47909967649",
".git/objects/fe/3b987e61ed346808d9aa023ce3073530ad7426": "dc7db10bf25046b27091222383ede515",
".git/objects/fe/7b72ed3f7ecbebbde9941ed66e84ce8e3a1b22": "b53d25cbab60693ba17f9f4f5e6d2b89",
".git/objects/fe/ed68f40c8d09f75957551d09793a38bb183564": "cc071b4d09a916478f3f4554326c43af",
".git/refs/heads/sub": "a2518622011d8716f91b56cfe715c6f0",
".git/refs/remotes/origin/sub": "a2518622011d8716f91b56cfe715c6f0",
"assets/AssetManifest.bin": "4e944103aa3529bf53523d834f9d495c",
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
"assets/fonts/MaterialIcons-Regular.otf": "b277e5baffde6a5f8e6c9b7cd53fbff8",
"assets/NOTICES": "94bc588b65cde94b64cb1157ab542e0a",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Brands-Regular-400.otf": "37e487e18dc2765b58c7166291e74d25",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Free-Regular-400.otf": "8d0acfbf774979914d3c0d736f4be13e",
"assets/packages/font_awesome_flutter/lib/fonts/Font-Awesome-7-Free-Solid-900.otf": "5a32a76c5cf7fff6443767a359c0f844",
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
"flutter_bootstrap.js": "1f4f9183b9156c07f310eb118100aa20",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"index.html": "ad74e0c489f7c6ca0bdadbe392c2eec6",
"/": "ad74e0c489f7c6ca0bdadbe392c2eec6",
"main.dart.js": "544a3aacb3de9cea655e8c009ab2b0f6",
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
