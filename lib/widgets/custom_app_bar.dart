import 'package:material_ui/material_ui.dart';
import 'package:flutter_ionicons/flutter_ionicons.dart';
import 'package:teaching/theme.dart';
import 'package:teaching/widgets/cart_button.dart';
import 'package:teaching/widgets/icon_with_badge.dart';
import 'package:teaching/widgets/search_bar_header.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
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
