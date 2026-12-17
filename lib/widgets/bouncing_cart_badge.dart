import 'package:material_ui/material_ui.dart';


class BouncingCartBadge extends StatefulWidget {
  const BouncingCartBadge({
    super.key,
    required this.count,
    required this.child,
  });

  final int count;
  final Widget child;

  @override
  State<BouncingCartBadge> createState() => _BouncingCartBadgeState();
}

class _BouncingCartBadgeState extends State<BouncingCartBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 1.0,
          end: 1.4,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 40,
      ),
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 1.4,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 60,
      ),
    ]).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant BouncingCartBadge oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.count != oldWidget.count && widget.count > 0) {
      _controller.forward(from: 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        widget.child,
        if (widget.count > 0)
          Positioned(
            top: -5,
            right: -9,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Badge(label: Text('${widget.count}')),
            ),
          ),
      ],
    );
  }
}
