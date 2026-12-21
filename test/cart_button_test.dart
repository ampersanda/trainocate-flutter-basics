import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:teaching/l10n/app_localizations.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/providers/cart.dart';
import 'package:teaching/screens/cart_screen.dart';
import 'package:teaching/widgets/cart_button.dart';

void main() {
  testWidgets('Cart badge shows 1 after adding a product', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(appBar: AppBar(actions: const [CartButton()])),
        ),
      ),
    );

    final container = ProviderScope.containerOf(
      tester.element(find.byType(CartButton)),
      listen: false,
    );

    container.read(cartProvider.notifier).add(Product.random(1));

    await tester.pump();
    await tester.pumpAndSettle();

    expect(
      find.descendant(of: find.byType(Badge), matching: find.text('1')),
      findsOneWidget,
    );
  });

  testWidgets('Cart badge shows 2 after adding two products', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(appBar: AppBar(actions: const [CartButton()])),
        ),
      ),
    );

    final container = ProviderScope.containerOf(
      tester.element(find.byType(CartButton)),
      listen: false,
    );

    container.read(cartProvider.notifier).add(Product.random(1));
    container.read(cartProvider.notifier).add(Product.random(2));

    await tester.pump();
    await tester.pumpAndSettle();

    expect(
      find.descendant(of: find.byType(Badge), matching: find.text('2')),
      findsOneWidget,
    );
  });

  testWidgets('Empty cart displays the empty state', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: CartScreen(),
        ),
      ),
    );

    await tester.pump();

    expect(find.byType(LottieBuilder), findsOneWidget);
    expect(find.byType(ListView), findsNothing);

    final buyButton = tester.widget<FilledButton>(find.byType(FilledButton));

    expect(buyButton.onPressed, isNull);
  });
}
