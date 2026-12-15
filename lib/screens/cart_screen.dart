import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/providers/cart.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  /// Dialog that returns true or false through Navigator.pop.
  Future<void> _confirmRemove(
    BuildContext context,
    WidgetRef ref,
    Product product,
  ) async {
    final remove = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove item?'),
        content: Text('Remove ${product.title} from the cart?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (remove ?? false) ref.read(cartProvider.notifier).remove(product);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cart = ref.watch(cartProvider).entries.toList();
    final total = ref.watch(cartTotalProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: cart.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, i) {
                final MapEntry(key: product, value: quantity) = cart[i];
                return ListTile(
                  leading: Image.network(product.image, width: 48),
                  title: Text(product.title),
                  subtitle: Text(
                    '$quantity x \$${product.price.toStringAsFixed(2)}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _confirmRemove(context, ref, product),
                  ),
                );
              },
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: cart.isEmpty
                ? null
                : () => Navigator.pushNamed(context, '/checkout'),
            child: Text('Checkout \$${total.toStringAsFixed(2)}'),
          ),
        ),
      ),
    );
  }
}
