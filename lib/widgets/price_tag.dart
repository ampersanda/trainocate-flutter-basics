import 'package:material_ui/material_ui.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/theme.dart';

/// Red price, then the struck-through original price and the discount.
class PriceTag extends StatelessWidget {
  const PriceTag({super.key, required this.product, this.fontSize = 18});

  final Product product;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final small = TextStyle(fontSize: fontSize * 0.65);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          rupiah(product.price),
          style: TextStyle(
            color: shopRed,
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (product.discount > 0)
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: rupiah(product.originalPrice),
                  style: small.copyWith(
                    color: Colors.grey,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                TextSpan(
                  text: '  ${product.discount}%',
                  style: small.copyWith(
                    color: shopRed,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
