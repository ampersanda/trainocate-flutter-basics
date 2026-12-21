// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get cart => 'Keranjang';

  @override
  String get emptyCart => 'Keranjangmu masih kosong';

  @override
  String get deleteItemQuestion => 'Hapus barang?';

  @override
  String get cancel => 'Batal';

  @override
  String get delete => 'Hapus';

  @override
  String get total => 'Total';

  @override
  String buy(int count) {
    return 'Beli ($count)';
  }

  @override
  String removeProduct(String productName) {
    return 'Hapus $productName dari keranjang?';
  }

  @override
  String buildLabel(String sha) {
    return 'build $sha';
  }

  @override
  String get switchLanguage => 'Ganti bahasa';

  @override
  String get languageChanged => 'Bahasa: Indonesia';

  @override
  String get chooseLanguage => 'Pilih bahasa';

  @override
  String get save => 'Simpan';
}
