import 'package:flutter/material.dart';

class StaggeredReveal extends StatelessWidget {
  final Animation<double> animation;

  final double start;
  final double end;

  final Offset beginOffset;
  final Curve curve;

  final Widget child;

  const StaggeredReveal({
    super.key,
    required this.animation,
    required this.start,
    required this.end,
    required this.child,
    this.beginOffset = const Offset(0, 0.15),
    this.curve = Curves.easeOutCubic,
  })  : assert(start >= 0 && start <= 1),
        assert(end >= 0 && end <= 1),
        assert(start < end);

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return child;
    }

    final revealAnimation = animation.drive(
      CurveTween(
        curve: Interval(
          start,
          end,
          curve: curve,
        ),
      ),
    );

    return FadeTransition(
      opacity: revealAnimation,
      child: SlideTransition(
        position: revealAnimation.drive(
          Tween<Offset>(
            begin: beginOffset,
            end: Offset.zero,
          ),
        ),
        child: child,
      ),
    );
  }
}
