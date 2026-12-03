import 'package:flutter/material.dart';

import 'package:ramajana05/core/theme/app_spacing.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class FooterAvailability extends StatefulWidget {
  final bool isAvailable;

  const FooterAvailability({
    super.key,
    required this.isAvailable,
  });

  @override
  State<FooterAvailability> createState() => _FooterAvailabilityState();
}

class _FooterAvailabilityState extends State<FooterAvailability>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateAnimation();
  }

  @override
  void didUpdateWidget(
    covariant FooterAvailability oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);
    _updateAnimation();
  }

  void _updateAnimation() {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    if (widget.isAvailable && !reduceMotion) {
      if (!_controller.isAnimating) {
        _controller.repeat();
      }
    } else {
      _controller.stop();
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final isDark = Theme.of(context).brightness == Brightness.dark;

    final statusColor = widget.isAvailable
        ? isDark
            ? const Color(0xFF42B883)
            : const Color(0xFF237A50)
        : colors.onSurfaceVariant;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 16,
          height: 16,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final progress = _controller.value;

              return Stack(
                alignment: Alignment.center,
                children: [
                  if (_controller.isAnimating)
                    Container(
                      width: 8 + progress * 8,
                      height: 8 + progress * 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: statusColor.withValues(
                          alpha: 0.25 * (1 - progress),
                        ),
                      ),
                    ),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: statusColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        AppSpacing.hXS,
        Flexible(
          child: Text(
            widget.isAvailable
                ? 'Available for opportunities'
                : 'Currently unavailable',
            style: AppTextStyles.bodySmall(context).copyWith(
              color: statusColor,
            ),
          ),
        ),
      ],
    );
  }
}
