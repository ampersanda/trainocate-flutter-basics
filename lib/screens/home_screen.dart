import 'package:flutter/material.dart';
import 'package:teaching/models/category_item.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/widgets/category_header.dart';
import 'package:teaching/widgets/custom_app_bar.dart';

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
          SliverToBoxAdapter(child: CategoryHeader(categories: _categories)),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.8,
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
        selectedItemColor: Colors.green,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_call_outlined),
            label: 'Feed',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'PLUS'),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt),
            label: 'Transaksi',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Akun'),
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
    return InkWell(
      onTap: () => Navigator.pushNamed(context, '/product', arguments: product),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Image.network(
              product.image,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
          Text(product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
          Text(
            '\$${product.price.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
