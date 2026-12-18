import 'package:material_ui/material_ui.dart';
import 'package:flutter_ionicons/flutter_ionicons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/providers/catalog.dart';
import 'package:teaching/theme.dart';
import 'package:teaching/widgets/category_header.dart';
import 'package:teaching/widgets/price_tag.dart';
import 'package:teaching/widgets/custom_app_bar.dart';
import 'package:teaching/providers/cart.dart';

/// A ConsumerWidget is a StatelessWidget that also gets a `ref`,
/// so it can read providers.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // watch: read the value and rebuild this page when it changes.
    final categories = ref.watch(categoriesProvider);
    final products = ref.watch(productsProvider);

    return Scaffold(
      appBar: CustomAppBar(),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [shopMint, Colors.white],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: CategoryHeader(categories: categories),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(8),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 0.66,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) =>
                  _GridItem(product: products[index]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: shopGreen,
        items: [
          BottomNavigationBarItem(
            // Outline when idle, filled when selected.
            icon: Icon(Ionicons.home_outline),
            activeIcon: Icon(Ionicons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Ionicons.play_circle_outline),
            label: 'Feed',
          ),
          BottomNavigationBarItem(
            icon: Icon(Ionicons.flash_outline),
            label: 'PLUS',
          ),
          BottomNavigationBarItem(
            icon: Icon(Ionicons.receipt_outline),
            label: 'Transaksi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Ionicons.person_outline),
            label: 'Akun',
          ),
        ],
      ),
    );
  }
}


class _GridItem extends ConsumerWidget {
  const _GridItem({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inCart = ref.watch(
      cartProvider.select((cart) => cart.containsKey(product)),
    );

    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap: () => Navigator.pushNamed(
          context,
          '/product',
          arguments: product,
        ),
        onLongPress: () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${product.title} disimpan ke wishlist')),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'product-${product.id}',
                    child: Image.network(
                      product.image,
                      fit: BoxFit.cover,
                    ),
                  ),
                  if (product.discount > 0)
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: const BoxDecoration(
                          color: shopRed,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(8),
                          ),
                        ),
                        child: Text(
                          '-${product.discount}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    product.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    children: [
                      Expanded(child: PriceTag(product: product)),
                      IconButton(
                        tooltip: inCart ? 'Hapus dari keranjang' : 'Tambah ke keranjang',
                        onPressed: () {
                          final cart = ref.read(cartProvider.notifier);

                          if (inCart) {
                            cart.remove(product);
                          } else {
                            cart.add(product);
                          }
                        },
                        icon: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 250),
                          child: inCart
                              ? const Icon(
                            Ionicons.checkmark,
                            key: ValueKey('tick'),
                            color: Colors.green,
                          )
                              : const Icon(
                            Ionicons.add,
                            key: ValueKey('add'),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    spacing: 4,
                    children: [
                      const Icon(
                        Ionicons.star,
                        size: 16,
                        color: Colors.amber,
                      ),
                      Text('${product.rating}'),
                      Text(
                        '•  ${product.sold} terjual',
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
