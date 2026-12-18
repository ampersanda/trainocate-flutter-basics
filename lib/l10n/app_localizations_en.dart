// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get cart => 'Cart';

  @override
  String get emptyCart => 'Your cart is empty';

  @override
  String get deleteItemQuestion => 'Remove item?';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Remove';

  @override
  String get total => 'Total';

  @override
  String buy(int count) {
    return 'Buy ($count)';
  }

  @override
  String removeProduct(String productName) {
    return 'Remove $productName from cart?';
  }

  @override
  String buildLabel(String sha) {
    return 'build $sha';
  }
}
