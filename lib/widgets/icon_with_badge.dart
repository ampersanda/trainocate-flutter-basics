import 'package:material_ui/material_ui.dart';

class IconWithBadge extends StatelessWidget {
  const IconWithBadge({super.key, required this.icon, required this.count});

  final Widget icon;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        icon,
        Positioned(
          top: -8,
          right: -8,
          child: Container(
            width: 24,
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.all(Radius.circular(8)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 2),
            child: Center(
              child: Text('$count', style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ],
    );
  }
}
