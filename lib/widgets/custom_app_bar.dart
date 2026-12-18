import 'package:material_ui/material_ui.dart';
import 'package:flutter_ionicons/flutter_ionicons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:teaching/l10n/app_localizations.dart';
import 'package:teaching/providers/locale.dart';
import 'package:teaching/theme.dart';
import 'package:teaching/widgets/cart_button.dart';
import 'package:teaching/widgets/icon_with_badge.dart';
import 'package:teaching/widgets/language_dialog.dart';
import 'package:teaching/widgets/search_bar_header.dart';

class CustomAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ColoredBox(
      color: shopMint,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            spacing: 16,
            children: [
              Expanded(
                child: SearchBarHeader(
                  onSearchPressed: () {},
                  onCameraPressed: null,
                  hintText: 'weighted blanket',
                ),
              ),
              // Switches every translated text between Indonesian and English.
              IconButton(
                icon: const Icon(Ionicons.language_outline),
                tooltip: AppLocalizations.of(context)!.switchLanguage,
                onPressed: () async {
                  // The language now on screen: the chosen one, or the
                  // browser's when nothing was chosen yet.
                  final current =
                      ref.read(localeProvider)?.languageCode ??
                      Localizations.localeOf(context).languageCode;

                  // Waits until the dialog closes: a language code on Save,
                  // null on Cancel or a tap outside.
                  final chosen = await showDialog<String>(
                    context: context,
                    builder: (_) => LanguageDialog(initial: current),
                  );
                  if (chosen == null || !context.mounted) return;

                  final newLocale = Locale(chosen);
                  ref.read(localeProvider.notifier).set(newLocale);

                  // The screen still shows the old language until it rebuilds,
                  // so look up the texts of the NEW language directly.
                  final l10n = lookupAppLocalizations(newLocale);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(
                        content: Text(l10n.languageChanged),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                },
              ),
              IconWithBadge(
                icon: Icon(Ionicons.chatbubble_ellipses_outline),
                count: 14,
              ),
              const CartButton(),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(120);
}
