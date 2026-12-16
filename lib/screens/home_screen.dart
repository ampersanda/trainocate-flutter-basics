import 'package:flutter/material.dart';
import 'package:teaching/models/category_item.dart';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: ListView.builder(
        itemBuilder: (context, index) {
          final i = index * 2;

          if (index == 0) {
            return Column(
              children: [
                CategoryHeader(categories: _categories),
                Row(
                  children: [
                    Expanded(child: _GridItem(category: _categories[i])),
                    Expanded(child: _GridItem(category: _categories[i + 1])),
                  ],
                ),
              ],
            );
          }

          return Row(
            children: [
              Expanded(child: _GridItem(category: _categories[i])),
              Expanded(child: _GridItem(category: _categories[i + 1])),
            ],
          );
        },
        itemCount: (_categories.length / 2).ceil(),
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
  const _GridItem({required this.category});

  final CategoryItem category;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [Image.network(category.imageUrl), Text('${category.text}')],
    );
  }
}
