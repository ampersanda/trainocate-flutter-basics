import 'package:material_ui/material_ui.dart';
import 'package:teaching/l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_ionicons/flutter_ionicons.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/providers/cart.dart';
import 'package:teaching/shared/build_info.dart';
import 'package:teaching/theme.dart';
import 'package:teaching/widgets/price_tag.dart';
import 'package:teaching/widgets/animated_cart_total.dart';
import 'package:lottie/lottie.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  /// Dialog that returns true or false through Navigator.pop.
  Future<bool> _confirmRemove(BuildContext context, Product product) async {
    final l10n = AppLocalizations.of(context)!;

    final remove = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteItemQuestion),
        content: Text(l10n.removeProduct(product.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );

    return remove ?? false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    final cart = ref.watch(cartProvider).entries.toList();
    final total = ref.watch(cartTotalProvider);
    final count = ref.watch(cartCountProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.cart)),

      body: cart.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset(
                    'assets/images/empty.json',
                    width: 220,
                    height: 220,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 12),
                  Text(l10n.emptyCart),
                ],
              ),
            )
          : ListView.separated(
              itemCount: cart.length,
              separatorBuilder: (_, _) =>
                  const Divider(thickness: 8, color: Color(0xFFF0F3F7)),
              itemBuilder: (context, i) {
                final MapEntry(key: product, value: quantity) = cart[i];
                // Swipe right to left to remove. The same dialog asks first.
                return Dismissible(
                  key: ValueKey(product.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: shopRed,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    child: const Icon(
                      Ionicons.trash_outline,
                      color: Colors.white,
                    ),
                  ),
                  confirmDismiss: (_) => _confirmRemove(context, product),
                  onDismissed: (_) =>
                      ref.read(cartProvider.notifier).remove(product),
                  child: _CartRow(
                    product: product,
                    quantity: quantity,
                    onRemove: () async {
                      if (await _confirmRemove(context, product)) {
                        ref.read(cartProvider.notifier).remove(product);
                      }
                    },
                    onChange: (delta) =>
                        ref.read(cartProvider.notifier).add(product, delta),
                  ),
                );
              },
            ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: Color(0xFFE5E7E9))),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l10n.total,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        AnimatedCartTotal(total: total),
                      ],
                    ),
                  ),
                  FilledButton(
                    onPressed: cart.isEmpty
                        ? null
                        : () => Navigator.pushNamed(context, '/checkout'),
                    child: Text(l10n.buy(count)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Which commit is live, so the team can tell a merge is deployed.
              Text(
                l10n.buildLabel(buildId),
                style: const TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartRow extends StatelessWidget {
  const _CartRow({
    required this.product,
    required this.quantity,
    required this.onRemove,
    required this.onChange,
  });

  final Product product;
  final int quantity;
  final VoidCallback onRemove;
  final ValueChanged<int> onChange;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              product.image,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  product.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 16),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(child: PriceTag(product: product)),
                    _QuantityBox(
                      quantity: quantity,
                      // At 1, the left button removes instead of going to 0.
                      onMinus: quantity == 1 ? onRemove : () => onChange(-1),
                      onPlus: () => onChange(1),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityBox extends StatelessWidget {
  const _QuantityBox({
    required this.quantity,
    required this.onMinus,
    required this.onPlus,
  });

  final int quantity;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD6DBE0)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: onMinus,
            icon: Icon(
              quantity == 1 ? Ionicons.trash_outline : Ionicons.remove,
            ),
          ),
          Text('$quantity', style: const TextStyle(fontSize: 16)),
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: onPlus,
            icon: const Icon(Ionicons.add),
          ),
        ],
      ),
    );
  }
}
