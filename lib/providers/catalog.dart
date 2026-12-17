import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:teaching/models/category_item.dart';
import 'package:teaching/models/product.dart';

/// The categories in the round header on the home page.
final categoriesProvider = Provider<List<CategoryItem>>(
  (ref) => const [
    CategoryItem(image: 'assets/images/category_1.jpg', text: 'Elektronik'),
    CategoryItem(image: 'assets/images/category_2.jpg', text: 'Fashion'),
    CategoryItem(image: 'assets/images/category_3.jpg', text: 'Rumah'),
    CategoryItem(image: 'assets/images/category_4.jpg', text: 'Hobi'),
    CategoryItem(image: 'assets/images/category_5.jpg', text: 'Olahraga'),
    CategoryItem(image: 'assets/images/category_6.jpg', text: 'Makanan'),
  ],
);

/// The products in the grid. Random each launch, stable while the app runs,
/// because a provider builds its value once and keeps it.
final productsProvider = Provider<List<Product>>(
  (ref) => List.generate(20, (i) => Product.random(i + 1)),
);
