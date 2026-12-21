import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:teaching/l10n/app_localizations.dart';
import 'package:teaching/providers/cart.dart';
import 'package:teaching/screens/checkout_screen.dart';

import 'package:teaching/models/product.dart';
import 'package:teaching/screens/address_screen.dart';

const testProduct = Product(
  id: 1,
  title: 'Test Product',
  price: 100000,
  description: 'Product for checkout testing',
  image: '',
);

Widget buildCheckoutApp({required Map<Product, int> initialCart}) {
  return ProviderScope(
    overrides: [initialCartProvider.overrideWithValue(initialCart)],
    child: MaterialApp(
      locale: const Locale('id'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const CheckoutScreen(),
      routes: {
        '/address': (_) => const AddressScreen(),
        '/success': (_) =>
            const Scaffold(body: Center(child: Text('Order success'))),
      },
    ),
  );
}

void main() {
  testWidgets('Non-empty cart displays checkout form', (tester) async {
    await tester.pumpWidget(buildCheckoutApp(initialCart: {testProduct: 1}));

    await tester.pumpAndSettle();

    expect(find.text('Keranjangmu masih kosong'), findsNothing);

    expect(find.text('Total belanja'), findsOneWidget);
    expect(find.text('Tanggal kirim'), findsOneWidget);
    expect(find.text('Isi alamat'), findsOneWidget);

    final payButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Bayar'),
    );

    expect(payButton.onPressed, isNull);
  });

  testWidgets('Checkout is blocked when cart becomes empty', (tester) async {
    await tester.pumpWidget(buildCheckoutApp(initialCart: {testProduct: 1}));

    await tester.pumpAndSettle();

    expect(find.text('Tanggal kirim'), findsOneWidget);

    final container = ProviderScope.containerOf(
      tester.element(find.byType(CheckoutScreen)),
      listen: false,
    );

    container.read(cartProvider.notifier).clear();

    await tester.pumpAndSettle();

    expect(container.read(cartCountProvider), 0);

    expect(find.text('Keranjangmu masih kosong'), findsOneWidget);

    expect(find.text('Tanggal kirim'), findsNothing);
    expect(find.text('Isi alamat'), findsNothing);

    final payButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Bayar'),
    );

    expect(payButton.onPressed, isNull);
  });

  testWidgets('Non-empty cart can complete checkout', (tester) async {
    await tester.pumpWidget(buildCheckoutApp(initialCart: {testProduct: 1}));

    await tester.pumpAndSettle();

    final container = ProviderScope.containerOf(
      tester.element(find.byType(CheckoutScreen)),
      listen: false,
    );

    final payFinder = find.widgetWithText(FilledButton, 'Bayar');

    expect(tester.widget<FilledButton>(payFinder).onPressed, isNull);

    // Fill the shipping address.
    await tester.tap(find.text('Isi alamat'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextField),
      'Alamat dummy untuk testing',
    );

    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();

    expect(find.text('Alamat dummy untuk testing'), findsOneWidget);

    // Payment remains disabled without a delivery date.
    expect(tester.widget<FilledButton>(payFinder).onPressed, isNull);

    // Select tomorrow as the delivery date.
    final tomorrow = DateTime.now().add(const Duration(days: 1));

    await tester.tap(find.text('Pilih tanggal'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('${tomorrow.day}').first);
    await tester.pumpAndSettle();

    final pickerContext = tester.element(find.byType(DatePickerDialog));

    final okLabel = MaterialLocalizations.of(pickerContext).okButtonLabel;

    await tester.tap(find.text(okLabel));
    await tester.pumpAndSettle();

    // All checkout requirements are satisfied.
    expect(tester.widget<FilledButton>(payFinder).onPressed, isNotNull);

    await tester.tap(payFinder);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    // The success page is still sliding in over the checkout form.
    expect(find.text('Keranjangmu masih kosong'), findsNothing);

    await tester.pumpAndSettle();

    expect(find.text('Order success'), findsOneWidget);
    expect(container.read(cartCountProvider), 0);
    expect(container.read(cartTotalProvider), 0);
  });

  testWidgets('Empty cart blocks checkout and displays empty state', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [initialCartProvider.overrideWithValue({})],
        child: const MaterialApp(
          locale: Locale('id'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: CheckoutScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Keranjangmu masih kosong'), findsOneWidget);

    expect(find.text('Tanggal kirim'), findsNothing);

    expect(find.text('Isi alamat'), findsNothing);

    final payButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Bayar'),
    );

    expect(payButton.onPressed, isNull);
  });
}
