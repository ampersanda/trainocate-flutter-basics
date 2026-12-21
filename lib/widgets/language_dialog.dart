import 'package:flutter_ionicons/flutter_ionicons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:teaching/l10n/app_localizations.dart';
import 'package:teaching/theme.dart';

/// Lets the user pick Indonesian or English. Closes with the language code
/// (`id` or `en`) on Save, or with null on Cancel.
class LanguageDialog extends StatefulWidget {
  const LanguageDialog({super.key, required this.initial});

  /// The language code selected when the dialog opens.
  final String initial;

  @override
  State<LanguageDialog> createState() => _LanguageDialogState();
}

class _LanguageDialogState extends State<LanguageDialog> {
  // Each language is written in its own language, so anyone can find theirs.
  static const _languages = {'id': 'Bahasa Indonesia', 'en': 'English'};

  late String _selected = widget.initial;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(l10n.chooseLanguage),
      contentPadding: const EdgeInsets.symmetric(vertical: 16),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final entry in _languages.entries)
            ListTile(
              title: Text(entry.value),
              selected: entry.key == _selected,
              selectedColor: shopGreen,
              trailing: entry.key == _selected
                  ? const Icon(Ionicons.checkmark)
                  : null,
              onTap: () => setState(() => _selected = entry.key),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _selected),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
