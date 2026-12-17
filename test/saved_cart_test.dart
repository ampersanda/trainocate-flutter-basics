import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:teaching/features/cart/cart_database.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/providers/cart.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  test('saved cart survives a reload', () async {
    final db = CartDatabase(path: inMemoryDatabasePath);

    addTearDown(() async {
      await (await db.database).close();
    });

    final first = ProviderContainer.test(
      overrides: [cartDatabaseProvider.overrideWithValue(db)],
    );

    final product = Product.random(1);

    first.read(cartProvider.notifier).add(product, 2);

    await first.read(cartProvider.notifier).flush();

    final saved = await db.loadCart();

    final second = ProviderContainer.test(
      overrides: [
        cartDatabaseProvider.overrideWithValue(db),
        initialCartProvider.overrideWithValue(saved),
      ],
    );

    expect(second.read(cartProvider)[Product.random(1)], 2);

    second.read(cartProvider.notifier).add(Product.random(1));

    await second.read(cartProvider.notifier).flush();

    expect(second.read(cartProvider).length, 1);
    expect(second.read(cartProvider)[Product.random(1)], 3);

    final restored = await db.loadCart();

    expect(restored[Product.random(1)], 3);
  });
}
