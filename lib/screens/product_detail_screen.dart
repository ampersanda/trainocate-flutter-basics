import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ionicons/flutter_ionicons.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/providers/cart.dart';
import 'package:teaching/theme.dart';
import 'package:teaching/widgets/cart_button.dart';
import 'package:teaching/widgets/price_tag.dart';
import 'package:teaching/features/share/share_product.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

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

  Future<void> _share(BuildContext context) async {
    final copied = await shareProduct(product);
    if (!context.mounted) return;
    if (copied) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Link disalin ke clipboard')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.title),
        actions: [
          IconButton(
            icon: const Icon(Ionicons.share_outline),
            onPressed: () => _share(context),
          ),
          const CartButton(),
        ],
      ),
      body: ListView(
        children: [
          AspectRatio(aspectRatio: 1, child: _LikeablePhoto(product: product)),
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
          child: Theme.of(context).platform == TargetPlatform.iOS
              ? CupertinoButton.filled(
                  onPressed: () => _addToCart(context, ref),
                  child: const Text('+ Keranjang'),
                )
              : FilledButton(
                  onPressed: () => _addToCart(context, ref),
                  child: const Text('+ Keranjang'),
                ),
        ),
      ),
    );
  }
}

/// Double-tap the photo to like it, like on Instagram.
class _LikeablePhoto extends StatefulWidget {
  const _LikeablePhoto({required this.product});

  final Product product;

  @override
  State<_LikeablePhoto> createState() => _LikeablePhotoState();
}

class _LikeablePhotoState extends State<_LikeablePhoto> {
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: () => setState(() => _liked = !_liked),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Hero(
            tag: 'product-${widget.product.id}',
            child: Image.network(widget.product.image, fit: BoxFit.cover),
          ),
          Positioned(
            right: 16,
            bottom: 16,
            child: AnimatedScale(
              scale: _liked ? 1 : 0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutBack,
              child: const Icon(Ionicons.heart, color: shopRed, size: 40),
            ),
          ),
        ],
      ),
    );
  }
}
