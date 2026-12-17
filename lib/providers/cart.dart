import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:teaching/models/product.dart';

/// Product -> quantity.
class Cart extends Notifier<Map<Product, int>> {
  @override
  Map<Product, int> build() => {};

  void add(Product product, [int quantity = 1]) =>
      state = {...state, product: (state[product] ?? 0) + quantity};

  void remove(Product product) => state = {...state}..remove(product);

  void clear() => state = {};
}

final cartProvider = NotifierProvider<Cart, Map<Product, int>>(Cart.new);

final cartCountProvider = Provider<int>(
  (ref) => ref.watch(cartProvider).values.fold(0, (sum, q) => sum + q),
);

final cartTotalProvider = Provider<double>(
  (ref) => ref
      .watch(cartProvider)
      .entries
      .fold(0, (sum, e) => sum + e.key.price * e.value),
);
