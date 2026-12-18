import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

const shopGreen = Color(0xFF00AA5B);
const shopMint = Color(0xFFD3F3E2);
const shopRed = Color(0xFFE02954);

final shopTheme = ThemeData(
  // Declared under fonts: in pubspec.yaml.
  fontFamily: 'PlusJakartaSans',
  colorScheme: ColorScheme.fromSeed(seedColor: shopGreen, primary: shopGreen),
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.white,
    titleTextStyle: TextStyle(
      color: Colors.black,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: shopGreen,
      minimumSize: const Size(0, 48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    ),
  ),
);

/// 60000 -> "Rp60.000"
// String rupiah(num value) {
//   final digits = value.round().toString();
//   final out = StringBuffer('Rp');
//   for (var i = 0; i < digits.length; i++) {
//     if (i > 0 && (digits.length - i) % 3 == 0) out.write('.');
//     out.write(digits[i]);
//   }
//   return out.toString();
// }

final _rupiahFormat = NumberFormat.currency(
  locale: 'id_ID',
  symbol: 'Rp',
  decimalDigits: 0,
);

/// 60000 -> "Rp60.000"
String rupiah(num amount) => _rupiahFormat.format(amount);
