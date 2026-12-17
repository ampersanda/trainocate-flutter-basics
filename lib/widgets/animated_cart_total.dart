import 'package:material_ui/material_ui.dart';

import 'package:teaching/theme.dart';

class AnimatedCartTotal extends StatelessWidget {
  const AnimatedCartTotal({super.key, required this.total});

  final double total;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: total, end: total),
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Text(
          total == 0 && value == 0 ? '-' : rupiah(value),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        );
      },
    );
  }
}
