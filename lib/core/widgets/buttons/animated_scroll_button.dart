import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_colors.dart';

class AnimatedScrollButton extends StatefulWidget {
  final VoidCallback onPressed;

  const AnimatedScrollButton({
    super.key,
    required this.onPressed,
  });

  @override
  State<AnimatedScrollButton> createState() => _AnimatedScrollButtonState();
}

class _AnimatedScrollButtonState extends State<AnimatedScrollButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _movement;

  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _movement = TweenSequence<double>([
      // First bounce
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: 7)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 25,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 7, end: 0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 25,
      ),

      // Second bounce
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: 5)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 25,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 5, end: 0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 25,
      ),
    ]).animate(_controller);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _timer?.cancel();
    _timer = null;

    final reduceMotion = MediaQuery.of(context).disableAnimations;

    if (reduceMotion) {
      _controller.stop();
      _controller.reset();
      return;
    }

    _timer = Timer.periodic(
      const Duration(seconds: 7),
      (_) {
        if (mounted && !_controller.isAnimating) {
          _controller.forward(from: 0);
        }
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: widget.onPressed,
      tooltip: 'Scroll to next section',
      mouseCursor: SystemMouseCursors.click,
      style: IconButton.styleFrom(
        foregroundColor: AppColors.pink,
        minimumSize: const Size(48, 48),
        hoverColor: AppColors.pink.withValues(alpha: 0.06),
      ),
      icon: AnimatedBuilder(
        animation: _movement,
        child: const Icon(
          Icons.arrow_downward_rounded,
          size: 24,
          color: AppColors.pink,
        ),
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(0, _movement.value),
            child: child,
          );
        },
      ),
    );
  }
}
