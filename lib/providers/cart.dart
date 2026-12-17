import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:teaching/features/cart/cart_database.dart';
import 'package:teaching/models/product.dart';

final cartDatabaseProvider = Provider<CartDatabase?>((ref) => null);

final initialCartProvider = Provider<Map<Product, int>>((ref) => {});

class Cart extends Notifier<Map<Product, int>> {
  Future<void> _pendingSave = Future.value();
  Future<void> flush() => _pendingSave;
  @override
  Map<Product, int> build() {
    return {...ref.watch(initialCartProvider)};
  }

  void add(Product product, [int quantity = 1]) {
    final updatedCart = {...state};

    final newQuantity = (updatedCart[product] ?? 0) + quantity;

    if (newQuantity <= 0) {
      updatedCart.remove(product);
    } else {
      updatedCart[product] = newQuantity;
    }

    _updateCart(updatedCart);
  }

  void remove(Product product) {
    _updateCart({...state}..remove(product));
  }

  void clear() {
    _updateCart({});
  }

  void _updateCart(Map<Product, int> updatedCart) {
    state = updatedCart;

    final database = ref.read(cartDatabaseProvider);

    if (database == null) return;

    final snapshot = Map<Product, int>.of(updatedCart);

    _pendingSave = _pendingSave.then((_) async {
      try {
        await database.saveCart(snapshot);
      } catch (error) {
        debugPrint('Failed to save cart: $error');
      }
    });
  }
}

final cartProvider = NotifierProvider<Cart, Map<Product, int>>(Cart.new);

final cartCountProvider = Provider<int>(
  (ref) =>
      ref.watch(cartProvider).values.fold(0, (sum, quantity) => sum + quantity),
);

final cartTotalProvider = Provider<double>(
  (ref) => ref
      .watch(cartProvider)
      .entries
      .fold(0.0, (sum, entry) => sum + entry.key.price * entry.value),
);
