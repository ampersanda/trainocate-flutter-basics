import 'package:material_ui/material_ui.dart';
import 'package:teaching/l10n/app_localizations.dart';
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
import 'package:teaching/providers/catalog.dart';
import 'package:teaching/providers/locale.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  CartDatabase? database;
  Map<Product, int> savedCart = {};

  try {
    if (kIsWeb) {
      databaseFactory = databaseFactoryFfiWeb;
    }

    final db = CartDatabase();

    savedCart = await db.loadCart();
    database = db;
  } catch (error, stackTrace) {
    debugPrint('Failed to initialize cart: $error');
    debugPrint('$stackTrace');
  }

  runApp(
    ProviderScope(
      overrides: [
        cartDatabaseProvider.overrideWithValue(database),
        initialCartProvider.overrideWithValue(savedCart),
      ],
      child: MyApp(cartStorageUnavailable: database == null),
    ),
  );
}

/// A ConsumerWidget so it can watch the chosen language.
class MyApp extends ConsumerWidget {
  const MyApp({super.key, this.cartStorageUnavailable = false});

  final bool cartStorageUnavailable;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Toko Pas',
      theme: shopTheme,
      // null follows the browser; the app bar button sets id or en.
      locale: ref.watch(localeProvider),

      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      initialRoute: '/',
      routes: {
        '/': (_) => const HomeScreen(),
        '/cart': (_) => const CartScreen(),
        '/checkout': (_) => const CheckoutScreen(),
        '/address': (_) => const AddressScreen(),
        '/success': (_) => const OrderSuccessScreen(),
      },
      // '/product' needs a Product, so it is built here from the arguments or route name.
      onGenerateRoute: (settings) {
        Product? product;

        final name = settings.name ?? '';
        if (name.startsWith('/product/')) {
          final idString = name.substring('/product/'.length);
          final id = int.tryParse(idString);
          if (id != null) {
            final products = ref.read(productsProvider);
            product = products.where((p) => p.id == id).firstOrNull;
          }
        } else if (name == '/product') {
          final productArg = settings.arguments;
          // Null lets Flutter skip '/product' when it opens '/product/7'.
          if (productArg is! Product) return null;
          product = productArg;
        }

        if (product == null) {
          return MaterialPageRoute<void>(
            settings: const RouteSettings(name: '/'),
            builder: (_) => const HomeScreen(),
          );
        }

        return MaterialPageRoute<void>(
          settings: RouteSettings(
            name: '/product/${product.id}',
            arguments: product,
          ),
          builder: (_) => ProductDetailScreen(product: product!),
        );
      },
      // On a wide browser window the shop stays phone-sized, centred.
      builder: (context, child) => ColoredBox(
        color: const Color(0xFFE9EDF0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            // Page transitions zoom past 480 px without this.
            child: ClipRect(
              child: cartStorageUnavailable
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const ColoredBox(
                          color: Color(0xFFFFF3CD),
                          child: SafeArea(
                            bottom: false,
                            child: Padding(
                              padding: EdgeInsets.all(12),
                              child: Text(
                                'Penyimpanan keranjang tidak tersedia. '
                                'Perubahan keranjang bersifat sementara.',
                                style: TextStyle(
                                  color: Color(0xFF664D03),
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(child: child ?? const SizedBox.shrink()),
                      ],
                    )
                  : child,
            ),
          ),
        ),
      ),
    );
  }
}
