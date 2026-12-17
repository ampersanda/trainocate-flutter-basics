import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/providers/cart.dart';
import 'package:teaching/providers/catalog.dart';
import 'package:teaching/theme.dart';

void main() {
  test('cart adds, counts, totals and removes', () {
    final container = ProviderContainer.test();
    final cart = container.read(cartProvider.notifier);
    const mug = Product(
      id: 1,
      title: 'Mug',
      price: 2.5,
      description: '',
      image: '',
    );

    cart.add(mug, 2);
    cart.add(mug);
    expect(container.read(cartCountProvider), 3);
    expect(container.read(cartTotalProvider), 7.5);

    cart.remove(mug);
    expect(container.read(cartProvider), isEmpty);
  });

  test('product JSON round trip', () {
    final product = Product.random(7);
    final copy = Product.fromJson(product.toJson());
    expect(copy.toJson(), product.toJson());
  });

  test('rupiah formats with dots', () {
    expect(rupiah(0), 'Rp0');
    expect(rupiah(999), 'Rp999');
    expect(rupiah(60000), 'Rp60.000');
    expect(rupiah(108199000), 'Rp108.199.000');
  });

  test('catalog providers give local categories and stable products', () {
    final container = ProviderContainer.test();

    final categories = container.read(categoriesProvider);
    expect(categories, hasLength(6));
    expect(
      categories.every((c) => c.image.startsWith('assets/images/')),
      isTrue,
    );

    // Read twice, same list: the products do not change while the app runs.
    expect(container.read(productsProvider), hasLength(20));
    expect(
      container.read(productsProvider),
      same(container.read(productsProvider)),
    );
  });
}
