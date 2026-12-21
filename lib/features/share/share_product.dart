// The browser version needs dart:js_interop, which `flutter test` does not have.
export 'share_product_stub.dart'
    if (dart.library.js_interop) 'share_product_web.dart';
