import 'dart:ui';

import 'package:flutter/material.dart';

class TopBarBackground extends StatelessWidget {
  final bool isScrolled;
  final Widget child;

  const TopBarBackground({
    super.key,
    required this.isScrolled,
    required this.child,
  });

  static const _duration = Duration(milliseconds: 250);
  static const _curve = Curves.easeInOutCubic;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: isScrolled ? 14 : 0,
          sigmaY: isScrolled ? 14 : 0,
        ),
        child: AnimatedContainer(
          duration: _duration,
          curve: _curve,
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor.withValues(
              alpha: isScrolled ? .92 : 1,
            ),
            border: Border(
              bottom: BorderSide(
                color: isScrolled
                    ? colorScheme.onSurface.withValues(
                        alpha: .08,
                      )
                    : Colors.transparent,
                width: 1,
              ),
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
