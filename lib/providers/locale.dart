import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The language the shop is shown in, chosen with the button in the app bar.
///
/// `null` means "follow the browser": MaterialApp then picks Indonesian or
/// English from the Chrome settings, as it did before this button existed.
class LocaleNotifier extends Notifier<Locale?> {
  @override
  Locale? build() => null;

  /// Indonesian becomes English, anything else (English or the browser
  /// default) becomes Indonesian. So from the start: id, en, id, en, ...
  /// The dialog uses [set], so only the tests call this now.
  void toggle() {
    state = state?.languageCode == 'id'
        ? const Locale('en')
        : const Locale('id');
  }

  /// Sets one language, used by the language dialog's Save button.
  void set(Locale locale) => state = locale;
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale?>(
  LocaleNotifier.new,
);
