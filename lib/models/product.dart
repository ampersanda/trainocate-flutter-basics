import 'dart:math';

class Product {
  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    this.discount = 0,
    this.rating = 0,
    this.sold = 0,
  });

  final int id;
  final String title;

  /// In rupiah, after the discount.
  final double price;
  final String description;
  final String image;

  /// Percent off, 0 when there is none.
  final int discount;
  final double rating;
  final int sold;

  double get originalPrice =>
      (price * 100 / (100 - discount) / 100).round() * 100.0;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'] as int,
    title: json['title'] as String,
    price: (json['price'] as num).toDouble(),
    description: json['description'] as String,
    image: json['image'] as String,
    discount: json['discount'] as int,
    rating: (json['rating'] as num).toDouble(),
    sold: json['sold'] as int,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'price': price,
    'description': description,
    'image': image,
    'discount': discount,
    'rating': rating,
    'sold': sold,
  };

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
      price: (_random.nextInt(490) + 10) * 1000.0,
      description:
          'A ${adjective.toLowerCase()} ${noun.toLowerCase()} for everyday use.',
      image: 'https://picsum.photos/seed/product-$id/400/400',
      discount: _random.nextBool() ? 0 : _random.nextInt(46) + 5,
      rating: (_random.nextInt(11) + 40) / 10,
      sold: _random.nextInt(500),
    );
  }
}
