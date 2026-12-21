import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:teaching/providers/locale.dart';

void main() {
  test('starts by following the browser', () {
    final container = ProviderContainer.test();
    expect(container.read(localeProvider), isNull);
  });

  test('toggle twice gives id, then en', () {
    final container = ProviderContainer.test();
    final locale = container.read(localeProvider.notifier);

    locale.toggle();
    expect(container.read(localeProvider)?.languageCode, 'id');

    locale.toggle();
    expect(container.read(localeProvider)?.languageCode, 'en');
  });

  test('set picks one language', () {
    final container = ProviderContainer.test();
    container.read(localeProvider.notifier).set(const Locale('en'));
    expect(container.read(localeProvider)?.languageCode, 'en');
  });
}
