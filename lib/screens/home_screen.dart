import 'package:flutter/material.dart';
import 'package:flutter_ionicons/flutter_ionicons.dart';
import 'package:teaching/models/category_item.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/theme.dart';
import 'package:teaching/widgets/category_header.dart';
import 'package:teaching/widgets/price_tag.dart';
import 'package:teaching/widgets/custom_app_bar.dart';
import 'package:teaching/widgets/add_to_cart_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<CategoryItem> _categories = [
    CategoryItem(
      imageUrl:
          'https://fastly.picsum.photos/id/373/200/200.jpg?hmac=WAwyn7yIFXuyUxxF4b3ijw7qJfIP7oBXicnozVoLj_o',
      text: 'Cek Hematmu',
    ),
    CategoryItem(
      imageUrl:
          'https://fastly.picsum.photos/id/373/200/200.jpg?hmac=WAwyn7yIFXuyUxxF4b3ijw7qJfIP7oBXicnozVoLj_o',
      text: 'Cek Hematmu1',
    ),
    CategoryItem(
      imageUrl:
          'https://fastly.picsum.photos/id/373/200/200.jpg?hmac=WAwyn7yIFXuyUxxF4b3ijw7qJfIP7oBXicnozVoLj_o',
      text: 'Cek Hematmu2',
    ),
    CategoryItem(
      imageUrl:
          'https://fastly.picsum.photos/id/373/200/200.jpg?hmac=WAwyn7yIFXuyUxxF4b3ijw7qJfIP7oBXicnozVoLj_o',
      text: 'Cek Hematmu3',
    ),
    CategoryItem(
      imageUrl:
          'https://fastly.picsum.photos/id/373/200/200.jpg?hmac=WAwyn7yIFXuyUxxF4b3ijw7qJfIP7oBXicnozVoLj_o',
      text: 'Cek Hematmu4',
    ),
    CategoryItem(
      imageUrl:
          'https://fastly.picsum.photos/id/373/200/200.jpg?hmac=WAwyn7yIFXuyUxxF4b3ijw7qJfIP7oBXicnozVoLj_o',
      text: 'Cek Hematmu5',
    ),
    CategoryItem(
      imageUrl:
          'https://fastly.picsum.photos/id/373/200/200.jpg?hmac=WAwyn7yIFXuyUxxF4b3ijw7qJfIP7oBXicnozVoLj_o',
      text: 'Cek Hematmu',
    ),
    CategoryItem(
      imageUrl:
          'https://fastly.picsum.photos/id/373/200/200.jpg?hmac=WAwyn7yIFXuyUxxF4b3ijw7qJfIP7oBXicnozVoLj_o',
      text: 'Cek Hematmu',
    ),
    CategoryItem(
      imageUrl:
          'https://fastly.picsum.photos/id/373/200/200.jpg?hmac=WAwyn7yIFXuyUxxF4b3ijw7qJfIP7oBXicnozVoLj_o',
      text: 'Cek Hematmu',
    ),
    CategoryItem(
      imageUrl:
          'https://fastly.picsum.photos/id/373/200/200.jpg?hmac=WAwyn7yIFXuyUxxF4b3ijw7qJfIP7oBXicnozVoLj_o',
      text: 'Cek Hematmu',
    ),
  ];

  // Random each launch, stable while the app runs.
  final List<Product> _products = List.generate(
    20,
    (i) => Product.random(i + 1),
  );

  @override
  Widget build(BuildContext context) {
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
                child: CategoryHeader(categories: _categories),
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
              itemCount: _products.length,
              itemBuilder: (context, index) =>
                  _GridItem(product: _products[index]),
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

class _GridItem extends StatelessWidget {
  const _GridItem({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      elevation: 1,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: InkWell(
        onTap: () =>
            Navigator.pushNamed(context, '/product', arguments: product),
        // Touch and hold.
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
                  // Same tag as on the detail page: Flutter flies the image
                  // from this card to the top of the detail page.
                  Hero(
                    tag: 'product-${product.id}',
                    child: Image.network(product.image, fit: BoxFit.cover),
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
                  PriceTag(product: product),
                  Row(
                    spacing: 4,
                    children: [
                      const Icon(Ionicons.star, size: 16, color: Colors.amber),
                      Text('${product.rating}'),
                      Text(
                        '•  ${product.sold} terjual',
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
              Align(
                alignment: Alignment.centerRight,
                child: AddToCartButton(product: product),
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
