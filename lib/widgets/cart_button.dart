import 'package:material_ui/material_ui.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ionicons/flutter_ionicons.dart';
import 'package:teaching/providers/cart.dart';
import 'package:teaching/widgets/bouncing_cart_badge.dart';

// Icons come from Ionicons (pub.dev/packages/flutter_ionicons), not Material Icons.
//   1. flutter pub add flutter_ionicons
//   2. import 'package:flutter_ionicons/flutter_ionicons.dart';
//   3. Icon(Ionicons.cart_outline)
// Find names at ionicons.com: replace dashes with underscores, so
// "cart-outline" becomes Ionicons.cart_outline. Each icon comes in three
// styles: Ionicons.cart (filled), Ionicons.cart_outline, Ionicons.cart_sharp.

/// Cart icon with the item count. Opens the cart.
class CartButton extends ConsumerWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(cartCountProvider);

    return IconButton(
      onPressed: () => Navigator.pushNamed(context, '/cart'),
      icon: BouncingCartBadge(
        count: count,
        child: const Icon(Ionicons.cart_outline),
      ),
    );
  }
}
