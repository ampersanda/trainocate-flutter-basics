import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:teaching/main.dart' as app;
import 'package:teaching/widgets/cart_button.dart';
import 'package:teaching/screens/cart_screen.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('add a product, see it in the cart', (tester) async {
    await app.main();
    await tester.pumpAndSettle();

    // 1. Ketuk kartu produk pertama di katalog
    await tester.tap(find.byType(Card).first);
    await tester.pumpAndSettle();

    // Ketuk tombol '+ Keranjang'
    await tester.tap(find.text('+ Keranjang'));
    await tester.pumpAndSettle();

    // Pilih kuantitas '1' di bottom sheet
    await tester.tap(find.text('1').last);
    await tester.pumpAndSettle();

    // 2. Pastikan badge keranjang menunjukkan angka 1
    expect(find.text('1'), findsWidgets);

    // 3. Ketuk tombol keranjang di App Bar
    await tester.tap(find.byType(CartButton));
    await tester.pumpAndSettle();

    // 4. Pastikan kita berada di halaman Keranjang
    expect(find.byType(CartScreen), findsOneWidget);
  });
}
