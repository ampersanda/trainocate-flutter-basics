import 'package:flutter/services.dart';
import 'package:teaching/models/product.dart';

/// Used where the browser is not available, such as `flutter test`.
Future<bool> shareProduct(Product product) async {
  await Clipboard.setData(ClipboardData(text: product.title));
  return true;
}
