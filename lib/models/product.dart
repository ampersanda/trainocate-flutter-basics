import 'dart:math';

class Product {
  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
  });

  final int id;
  final String title;
  final double price;
  final String description;
  final String image;

  static final _random = Random();
  static const _adjectives = ['Classic', 'Smart', 'Eco', 'Mini', 'Pro', 'Cozy'];
  static const _nouns = [
    'Backpack',
    'Headphones',
    'Mug',
    'Sneakers',
    'Lamp',
    'Watch',
  ];

  /// A made-up product with a random name, price and picsum photo.
  factory Product.random(int id) {
    final adjective = _adjectives[_random.nextInt(_adjectives.length)];
    final noun = _nouns[_random.nextInt(_nouns.length)];
    return Product(
      id: id,
      title: '$adjective $noun',
      price: (_random.nextInt(9000) + 1000) / 100,
      description:
          'A ${adjective.toLowerCase()} ${noun.toLowerCase()} for everyday use.',
      image: 'https://picsum.photos/seed/product-$id/400/400',
    );
  }
}
