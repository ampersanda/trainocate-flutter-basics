import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'package:web/web.dart' as web;
import 'package:flutter/services.dart';

import '../../models/product.dart';

Future<bool> shareProduct(Product product) async {
  final url = 'https://dummyjson.com/products/${product.id}';

  final navigator = web.window.navigator;

  // Periksa apakah browser mendukung fitur Share.
  if (navigator.has('share')) {
    final data = web.ShareData(
      title: product.title,
      url: url,
    );

    await navigator.share(data).toDart;
    return false;
  }

  // Jika browser tidak mendukung Share, salin link.
  await Clipboard.setData(
    ClipboardData(text: url),
  );

  return true;
}

