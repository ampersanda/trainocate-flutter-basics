import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:teaching/models/product.dart';
import 'package:teaching/screens/address_screen.dart';
import 'package:teaching/screens/cart_screen.dart';
import 'package:teaching/screens/checkout_screen.dart';
import 'package:teaching/screens/home_screen.dart';
import 'package:teaching/screens/order_success_screen.dart';
import 'package:teaching/screens/product_detail_screen.dart';
import 'package:teaching/theme.dart';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'package:teaching/features/cart/cart_database.dart';
import 'package:teaching/providers/cart.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }

  final database = CartDatabase();
  final savedCart = await database.loadCart();

  runApp(
    ProviderScope(
      overrides: [
        cartDatabaseProvider.overrideWithValue(database),
        initialCartProvider.overrideWithValue(savedCart),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: shopTheme,
      initialRoute: '/',
      routes: {
        '/': (_) => const HomeScreen(),
        '/cart': (_) => const CartScreen(),
        '/checkout': (_) => const CheckoutScreen(),
        '/address': (_) => const AddressScreen(),
        '/success': (_) => const OrderSuccessScreen(),
      },
      // '/product' needs a Product, so it is built here from the arguments.
      onGenerateRoute: (settings) {
        if (settings.name != '/product') return null;
        final product = settings.arguments! as Product;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => ProductDetailScreen(product: product),
        );
      },
      // On a wide browser window the shop stays phone-sized, centred.
      builder: (context, child) => ColoredBox(
        color: const Color(0xFFE9EDF0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            // Page transitions zoom past 480 px without this.
            child: ClipRect(child: child),
          ),
        ),
      ),
    );
  }
}
