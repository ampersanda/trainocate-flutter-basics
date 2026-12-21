import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'package:web/web.dart' as web;
import 'package:flutter/services.dart';

import 'package:teaching/models/product.dart';

/// Shares [product] with the browser's share sheet.
///
/// Returns true when the browser has no share sheet and the link was copied
/// to the clipboard instead, so the caller can show a SnackBar.
Future<bool> shareProduct(Product product) async {
  final url = Uri.base
      .removeFragment()
      .resolve('#/product/${product.id}')
      .toString();

  final navigator = web.window.navigator;

  // Periksa apakah browser mendukung fitur Share.
  if (navigator.has('share')) {
    final data = web.ShareData(title: product.title, url: url);

    try {
      await navigator.share(data).toDart;
    } catch (_) {
      // The user closed the share sheet: nothing to do.
    }
    return false;
  }

  // Jika browser tidak mendukung Share, salin link.
  await Clipboard.setData(ClipboardData(text: url));

  return true;
}
