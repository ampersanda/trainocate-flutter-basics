
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/providers/cart.dart';

const mug = Product(
  id: 1,
  title: 'Mug',
  price: 2.5,
  description: '',
  image: '',
);

void main() {
  test('adding the same product twice creates one row with quantity 2', () {
    final container = ProviderContainer.test();
    final cart = container.read(cartProvider.notifier);

    const mug = Product(
      id: 1,
      title: 'Mug',
      price: 2.5,
      description: '',
      image: '',
    );

    cart.add(mug);
    cart.add(mug);

    expect(container.read(cartProvider), hasLength(1));
    expect(container.read(cartProvider)[mug], 2);
    expect(container.read(cartCountProvider), 2);
  });

  test('clear empties cart and total becomes zero', () {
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
    expect(container.read(cartTotalProvider), 5.0);

    cart.clear();

    expect(container.read(cartProvider), isEmpty);
    expect(container.read(cartTotalProvider), 0);
  });
}
