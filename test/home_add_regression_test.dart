import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:teaching/l10n/app_localizations.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/providers/cart.dart';
import 'package:teaching/screens/home_screen.dart';

void main() {
  testWidgets('tapping the grid button on a product already in the cart '
      'keeps its quantity', (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final product = Product.random(1);
    await tester.pumpWidget(
      ProviderScope(
        // Three of product 1 are already in the cart, as after
        // "+ Keranjang, 3" on the detail page.
        overrides: [
          initialCartProvider.overrideWithValue({product: 3}),
        ],
        // The app bar's language button (#28) needs the translations.
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: HomeScreen(),
        ),
      ),
    );
    await tester.pump();
    // Image.network cannot load in a test: drop those errors only.
    while (tester.takeException() != null) {}

    final container = ProviderScope.containerOf(
      tester.element(find.byType(HomeScreen)),
    );
    expect(container.read(cartCountProvider), 3);

    // The button of the first card. Before #37 its tooltip said
    // "Hapus dari keranjang" and a tap removed all 3; now every card's
    // button only adds, so take the first one.
    await tester.tap(find.byTooltip('Tambah ke keranjang').first);
    await tester.pump();
    while (tester.takeException() != null) {}

    expect(
      container.read(cartProvider)[product],
      isNotNull,
      reason: 'one tap on the list removed all 3 from the cart',
    );
    expect(
      container.read(cartProvider)[product],
      4,
      reason: 'the grid button adds one more',
    );
  });
}
