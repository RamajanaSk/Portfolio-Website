import 'dart:math';

import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_colors.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class TopBarButton extends StatefulWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isActive;

  const TopBarButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isActive = false,
  });

  @override
  State<TopBarButton> createState() => _TopBarButtonState();
}

class _TopBarButtonState extends State<TopBarButton> {
  static final _random = Random();

  static const _animationDuration = Duration(milliseconds: 200);
  static const _animationCurve = Curves.easeInOutCubic;

  static const double _verticalPadding = 8;
  static const double _indicatorHeight = 2;

  bool _isHovered = false;

  Color? _hoverColor;
  Color? _selectedColor;

  // ─────────────────────────────────────────────
  // Colors
  // ─────────────────────────────────────────────

  List<Color> get _hoverColors {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return [
      isDark ? AppColors.pink : const Color(0xFFD41473),
      isDark ? AppColors.logoLightPurple : AppColors.logoPurple,
      isDark ? AppColors.blue : const Color(0xFF0875C1),
    ];
  }

  Color _resolveTextColor(ColorScheme colors) {
    if (widget.onPressed == null) {
      return colors.onSurface.withValues(alpha: 0.38);
    }

    if (widget.isActive) {
      return _selectedColor ?? colors.primary;
    }

    if (_isHovered) {
      return _hoverColor ?? colors.primary;
    }

    return colors.onSurface;
  }

  Color _generateHoverColor() {
    final availableColors =
        _hoverColors.where((color) => color != _hoverColor).toList();

    return availableColors[_random.nextInt(availableColors.length)];
  }

  // ─────────────────────────────────────────────
  // Interaction
  // ─────────────────────────────────────────────

  void _onHover(bool isHovered) {
    if (_isHovered == isHovered) return;

    setState(() {
      _isHovered = isHovered;

      if (isHovered && !widget.isActive) {
        _hoverColor = _generateHoverColor();
      }
    });
  }

  void _onPressed() {
    if (!widget.isActive) {
      final colors = Theme.of(context).colorScheme;

      setState(() {
        _selectedColor =
            _isHovered ? _hoverColor ?? colors.primary : colors.primary;
      });
    }

    widget.onPressed?.call();
  }

  @override
  void didUpdateWidget(covariant TopBarButton oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.isActive && !widget.isActive) {
      _selectedColor = null;
    }
  }

  // ─────────────────────────────────────────────
  // Build
  // ─────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textColor = _resolveTextColor(colors);

    final duration = MediaQuery.of(context).disableAnimations
        ? Duration.zero
        : _animationDuration;

    final textStyle = AppTextStyles.labelLarge(context).copyWith(
      color: textColor,
    );

    return Semantics(
      selected: widget.isActive,
      child: TextButton(
        onPressed: widget.onPressed != null ? _onPressed : null,
        onHover: _onHover,
        style: TextButton.styleFrom(
          minimumSize: const Size(0, 48),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: _verticalPadding,
              ),
              child: AnimatedDefaultTextStyle(
                duration: duration,
                curve: _animationCurve,
                style: textStyle,
                child: Text(
                  widget.text.toUpperCase(),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: AnimatedScale(
                scale: widget.isActive ? 1 : 0,
                duration: duration,
                curve: _animationCurve,
                alignment: Alignment.center,
                child: AnimatedContainer(
                  duration: duration,
                  curve: _animationCurve,
                  height: _indicatorHeight,
                  decoration: BoxDecoration(
                    color: textColor,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(2),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
