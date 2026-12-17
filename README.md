# Flutter training: the shop app

The app we build together during the Flutter training. It is a small shop
that grows one topic at a time: a grid of products, a detail page, a cart,
checkout, gestures and animation.

- Slides: [ampersanda.dev/decks](https://ampersanda.dev/decks/)
- Products API (JSON for `GET`): [api/products.json](https://raw.githubusercontent.com/ampersanda/trainocate-flutter-basics/day3-navigation/api/products.json)

## Run it

```sh
git clone https://github.com/ampersanda/trainocate-flutter-basics.git
cd trainocate-flutter-basics
git checkout day3-navigation
flutter pub get
flutter run
```

## Learn it step by step

Every commit adds one topic and builds on its own. Open a commit to see only
what changed for that topic, or check it out to run the app as it was at that
step:

```sh
git checkout a4e858d      # jump to a step
git checkout day3-navigation   # back to the latest
```

### Day 2: widgets and layouts ([slides](https://ampersanda.dev/decks/flutter-day2/), branch [`gridview-example`](https://github.com/ampersanda/trainocate-flutter-basics/tree/gridview-example))

| Step | Commit | What you learn |
|---|---|---|
| 1 | [`e05eefe`](https://github.com/ampersanda/trainocate-flutter-basics/commit/e05eefe) | `GridView.builder` instead of building rows by hand |
| 2 | [`64f58ae`](https://github.com/ampersanda/trainocate-flutter-basics/commit/64f58ae) | `CustomScrollView` with slivers, so the header scrolls with the grid |

### Day 3: navigation, state and gestures ([slides](https://ampersanda.dev/decks/flutter-day3/), branch [`day3-navigation`](https://github.com/ampersanda/trainocate-flutter-basics/tree/day3-navigation))

| Step | Commit | What you learn |
|---|---|---|
| 3 | [`a4e858d`](https://github.com/ampersanda/trainocate-flutter-basics/commit/a4e858d) | A `Product` model, random products with picsum images |
| 4 | [`2ef82cb`](https://github.com/ampersanda/trainocate-flutter-basics/commit/2ef82cb) | Named routes, `Navigator.pushNamed` with arguments, `onGenerateRoute` |
| 5 | [`be1fd44`](https://github.com/ampersanda/trainocate-flutter-basics/commit/be1fd44) | Riverpod: `Notifier`, `NotifierProvider`, `ConsumerWidget`, a cart badge |
| 6 | [`87dba62`](https://github.com/ampersanda/trainocate-flutter-basics/commit/87dba62) | `showModalBottomSheet`, returning a value with `Navigator.pop` |
| 7 | [`c0b7b54`](https://github.com/ampersanda/trainocate-flutter-basics/commit/c0b7b54) | `showDialog` to confirm, returning `true` or `false` |
| 8 | [`74ad19b`](https://github.com/ampersanda/trainocate-flutter-basics/commit/74ad19b) | `showDatePicker` on a checkout page |
| 9 | [`d557dc1`](https://github.com/ampersanda/trainocate-flutter-basics/commit/d557dc1) | `pushNamedAndRemoveUntil` and `popUntil` |
| 10 | [`ec4b5ec`](https://github.com/ampersanda/trainocate-flutter-basics/commit/ec4b5ec) | `fromJson` and `toJson`, and the JSON file the app will `GET` later |
| 11 | [`8f0e951`](https://github.com/ampersanda/trainocate-flutter-basics/commit/8f0e951) | Polish: a theme, cards, Rupiah prices, a quantity stepper |
| 12 | [`e40159c`](https://github.com/ampersanda/trainocate-flutter-basics/commit/e40159c) | Icons from a package: Ionicons |
| 13 | [`1649ced`](https://github.com/ampersanda/trainocate-flutter-basics/commit/1649ced) | `Hero` animation from the grid to the detail page |
| 14 | [`c18f258`](https://github.com/ampersanda/trainocate-flutter-basics/commit/c18f258) | Gesture: long press (`onLongPress`) |
| 15 | [`49c2634`](https://github.com/ampersanda/trainocate-flutter-basics/commit/49c2634) | Gesture: double tap (`GestureDetector`, `onDoubleTap`) |
| 16 | [`3950f75`](https://github.com/ampersanda/trainocate-flutter-basics/commit/3950f75) | Gesture: swipe to remove (`Dismissible`) |
| 17 | [`4d212d8`](https://github.com/ampersanda/trainocate-flutter-basics/commit/4d212d8) | `pushNamed` with `arguments` and `pop` with a result: edit the delivery address |

## Day 4: team project

Work happens on `feat/final-project`. Make your branch from it, and open your pull request into it.
Slides: [Team project, step by step](https://ampersanda.dev/decks/project/).

## Where things are

```
lib/
  main.dart          routes and theme
  theme.dart         colors and the rupiah() formatter
  models/            Product, CategoryItem
  providers/cart.dart  the Riverpod cart
  screens/           home, detail, cart, checkout, success
  widgets/           app bar, search bar, cart button, price tag
api/products.json    sample data for a GET request
test/                cart, JSON and rupiah tests
```

## Further reading

- [Navigation](https://docs.flutter.dev/ui/navigation)
- [Riverpod](https://riverpod.dev/docs/introduction/getting_started)
- [Gestures](https://docs.flutter.dev/ui/interactivity/gestures)
- [Hero animations](https://docs.flutter.dev/ui/animations/hero-animations)
- [JSON](https://docs.flutter.dev/data-and-backend/serialization/json)
- [Ionicons](https://ionicons.com), used through [flutter_ionicons](https://pub.dev/packages/flutter_ionicons)
- [Widget catalog](https://docs.flutter.dev/ui/widgets)
