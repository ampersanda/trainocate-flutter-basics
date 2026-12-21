import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:teaching/main.dart';
import 'package:teaching/screens/home_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final fontLoader = FontLoader('PlusJakartaSans')
      ..addFont(rootBundle.load('assets/fonts/PlusJakartaSans-Regular.ttf'))
      ..addFont(rootBundle.load('assets/fonts/PlusJakartaSans-Bold.ttf'));

    await fontLoader.load();
  });

  testWidgets('MyApp can start successfully', (tester) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final originalOnError = FlutterError.onError;

    FlutterError.onError = (details) {
      final exception = details.exception;

      if (exception is NetworkImageLoadException &&
          exception.statusCode == 400 &&
          exception.uri.host == 'picsum.photos') {
        return;
      }

      originalOnError?.call(details);
    };

    try {
      await tester.pumpWidget(const ProviderScope(child: MyApp()));

      await tester.pump();

      expect(find.byType(MyApp), findsOneWidget);
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    } finally {
      FlutterError.onError = originalOnError;
    }
  });
}
