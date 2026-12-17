# Day 4 release: the shop comes alive (Flutter web)

What `feat/final-project` should look like at the end of Day 4. Every picture was taken from a finished
version of the app running in Chrome. The code is not here: building it is the job.

Run it with `flutter run -d chrome`.

## #6 Init project (merged in #16)

- [x] Flutter 3.50.3 stable on every laptop
- [x] Packages added once in the init commit: flutter_riverpod, dio, intl, lottie, sqflite, sqflite_common_ffi_web, web, flutter_ionicons (dev: sqflite_common_ffi)
- [x] `web/sqlite3.wasm` and `web/sqflite_sw.js` from `dart run sqflite_common_ffi_web:setup` are committed
- [x] Plus Jakarta Sans bundled as a font (`assets/fonts/`, 400 and 700), set as `fontFamily` in the theme
- [x] Category images downloaded from picsum into `assets/images/`, shown with `Image.asset`
- [x] Products and categories come from Riverpod providers
- [x] App icon: a 1024×1024 source in `assets/icon/app_icon.png` ([this one](assets/app_icon.png) or your own), web icons generated with `flutter_launcher_icons` (`web: generate: true`, `theme_color: "#00AA5B"`)
- [x] `web/manifest.json` name and short name, and the `<title>` in `web/index.html`, say "Toko Pas"

<img src="home.png" width="300" alt="Home in Chrome with the bundled font and local category images">

<img src="app-icon.png" width="600" alt="Toko Pas icon as an installed app, as a maskable icon and in a browser tab">

## #8 Pair A: saved cart in SQLite

- [ ] The cart is saved in SQLite in the browser (sqflite with `databaseFactoryFfiWeb`) and survives a page reload
- [ ] Checkout empties the saved cart too
- [ ] `Product` has `==` and `hashCode` by `id`, so a reloaded cart still matches products added later

| Before reload | After reload |
|---|---|
| <img src="cart-before-reload.png" width="260"> | <img src="cart-after-reload.png" width="260"> |

## #2 Pair A, coder: bouncing badge and animated total (merged in #18)

- [x] The cart badge grows and shrinks back each time the cart changes (`AnimationController`, `ScaleTransition`)
- [x] The cart total counts from the old value to the new one (`TweenAnimationBuilder`)

| Badge | Total |
|---|---|
| <img src="badge-bounce.gif" width="260"> | <img src="cart-total.gif" width="260"> |

## #3 Pair A, new: add button tick and empty cart

- [ ] "+ Keranjang" turns into a tick for a moment after adding (`AnimatedSwitcher`)
- [ ] An empty cart plays a Lottie animation (`assets/empty_cart.json`)

| Add to cart | Empty cart |
|---|---|
| <img src="add-tick-badge.gif" width="260"> | <img src="empty-cart.gif" width="260"> |

## #4 Pair B, coder: share (merged in #17)

- [x] Share button on the detail page, `navigator.share` through `dart:js_interop`
- [x] No share sheet (Firefox on desktop): the link is copied and a SnackBar says "Link disalin"

<img src="share-fallback.png" width="300" alt="Detail page with the Link disalin SnackBar">

## #5 Pair B, new: Rupiah and buy bar

- [ ] Prices formatted by `intl` (`NumberFormat.currency`, locale `id`), same output as before: Rp129.000
- [ ] Buy bar: "+ Keranjang" and "Beli". Material in Chrome, Cupertino when the browser is an iPhone

| Chrome | iPhone (Chrome DevTools device mode) |
|---|---|
| <img src="detail.png" width="260"> | <img src="detail-ios.png" width="260"> |

## Conflict drill

Pair A's newcomer sets the title to `Toko Pas`, Pair B's newcomer to `Pas Shop`. After the leader merges Pair A's pull request:

```text
$ git merge main
Auto-merging lib/main.dart
CONFLICT (content): Merge conflict in lib/main.dart
Automatic merge failed; fix conflicts and then commit the result.

$ git status --short
UU lib/main.dart

$ cat lib/main.dart
<<<<<<< HEAD
      title: 'Pas Shop',
=======
      title: 'Toko Pas',
>>>>>>> main
```

## Done

- [ ] `flutter analyze` clean, `flutter test` passes
- [ ] All six issues closed by squash-merged pull requests
