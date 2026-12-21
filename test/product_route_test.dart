import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:teaching/main.dart';
import 'package:teaching/screens/home_screen.dart';
import 'package:teaching/screens/product_detail_screen.dart';

void main() {
  testWidgets('onGenerateRoute reads product ID from route name /product/7', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    tester.takeException();

    final state = tester.state(find.byType(Navigator)) as NavigatorState;
    state.pushNamed('/product/7');
    await tester.pumpAndSettle();
    tester.takeException();

    expect(find.byType(ProductDetailScreen), findsOneWidget);
    final detailScreen = tester.widget<ProductDetailScreen>(
      find.byType(ProductDetailScreen),
    );
    expect(detailScreen.product.id, 7);
  });

  testWidgets('onGenerateRoute falls back to home on unknown product ID', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    tester.takeException();

    final state = tester.state(find.byType(Navigator)) as NavigatorState;
    state.pushNamed('/product/999');
    await tester.pumpAndSettle();
    tester.takeException();

    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
