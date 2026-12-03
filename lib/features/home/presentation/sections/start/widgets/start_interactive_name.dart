import 'package:flutter/material.dart';

import 'package:ramajana05/core/theme/app_colors.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class StartInteractiveName extends StatefulWidget {
  final VoidCallback onPressed;
  final bool isMobile;

  const StartInteractiveName({
    super.key,
    required this.onPressed,
    required this.isMobile,
  });

  @override
  State<StartInteractiveName> createState() => _StartInteractiveNameState();
}

class _StartInteractiveNameState extends State<StartInteractiveName> {
  static const _hoverDuration = Duration(milliseconds: 220);

  bool _isHovered = false;
  bool _isFocused = false;

  bool get _isActive => _isHovered || _isFocused;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final active = _isActive;

    final nameColor = active ? AppColors.pink : colors.onSurface;

    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : _hoverDuration;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => _isHovered = true);
      },
      onExit: (_) {
        setState(() => _isHovered = false);
      },
      child: TextButton(
        onPressed: widget.onPressed,
        onFocusChange: (focused) {
          setState(() => _isFocused = focused);
        },
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            vertical: 6,
          ),
          alignment: Alignment.centerLeft,
          foregroundColor: nameColor,
          overlayColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: AnimatedDefaultTextStyle(
                    duration: duration,
                    curve: Curves.easeOutCubic,
                    style: AppTextStyles.headlineMedium(context).copyWith(
                      color: nameColor,
                    ),
                    child: const Text(
                      'Ramajana Skopljak',
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                AnimatedContainer(
                  duration: duration,
                  curve: Curves.easeOutCubic,
                  width: widget.isMobile ? 32 : 38,
                  height: widget.isMobile ? 32 : 38,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: active
                        ? AppColors.pink
                        : AppColors.pink.withValues(
                            alpha: 0.04,
                          ),
                  ),
                  child: Center(
                    child: AnimatedSlide(
                      duration: duration,
                      curve: Curves.easeOutCubic,
                      offset: active ? const Offset(0.10, -0.10) : Offset.zero,
                      child: Icon(
                        Icons.arrow_outward_rounded,
                        size: 19,
                        color:
                            active ? const Color(0xFF101010) : AppColors.pink,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
