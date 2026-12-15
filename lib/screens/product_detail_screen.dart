import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ionicons/flutter_ionicons.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/providers/cart.dart';
import 'package:teaching/widgets/cart_button.dart';
import 'package:teaching/widgets/price_tag.dart';

class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  /// Bottom sheet that returns the picked quantity through Navigator.pop.
  Future<int?> _pickQuantity(BuildContext context) {
    return showModalBottomSheet<int>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ListTile(title: Text('Berapa banyak?')),
            for (var n = 1; n <= 5; n++)
              ListTile(
                title: Text('$n'),
                onTap: () => Navigator.pop(context, n),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _addToCart(BuildContext context, WidgetRef ref) async {
    final quantity = await _pickQuantity(context);
    if (quantity == null || !context.mounted) return;

    ref.read(cartProvider.notifier).add(product, quantity);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        persist: false,
        content: Text('$quantity x ${product.title} masuk keranjang'),
        action: SnackBarAction(
          label: 'Lihat',
          onPressed: () => Navigator.pushNamed(context, '/cart'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title), actions: const [CartButton()]),
      body: ListView(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Hero(
              tag: 'product-${product.id}',
              child: Image.network(product.image, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 8,
              children: [
                PriceTag(product: product, fontSize: 26),
                Text(
                  product.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Row(
                  spacing: 4,
                  children: [
                    const Icon(Ionicons.star, size: 18, color: Colors.amber),
                    Text('${product.rating}'),
                    Text(
                      '•  ${product.sold} terjual',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                const Divider(height: 24),
                Text(product.description),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: () => _addToCart(context, ref),
            child: const Text('+ Keranjang'),
          ),
        ),
      ),
    );
  }
}
