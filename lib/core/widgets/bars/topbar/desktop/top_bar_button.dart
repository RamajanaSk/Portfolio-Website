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
  static final Random _random = Random();

  static const _animationDuration = Duration(
    milliseconds: 200,
  );

  bool _isHovered = false;

  Color? _hoverColor;
  Color? _selectedColor;

  // ================================================
  // HOVER COLORS
  // ================================================

  List<Color> _getHoverColors() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return [
      isDark ? AppColors.pink : const Color(0xFFD41473),
      isDark ? AppColors.logoLightPurple : AppColors.logoPurple,
      isDark ? AppColors.blue : const Color(0xFF0875C1),
    ];
  }

  // ================================================
  // HOVER
  // ================================================

  void _onHover(bool isHovered) {
    if (_isHovered == isHovered) return;

    setState(() {
      _isHovered = isHovered;

      if (isHovered && !widget.isActive) {
        final availableColors =
            _getHoverColors().where((color) => color != _hoverColor).toList();

        _hoverColor = availableColors[_random.nextInt(availableColors.length)];
      }
    });
  }

  // ================================================
  // SELECTION
  // ================================================

  void _onPressed() {
    if (!widget.isActive) {
      setState(() {
        _selectedColor = _isHovered
            ? _hoverColor ?? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.primary;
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

  // ================================================
  // BUILD
  // ================================================

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textStyle = AppTextStyles.topBarTextButton(context);

    final Color textColor;

    if (widget.isActive) {
      textColor = _selectedColor ?? colorScheme.primary;
    } else if (_isHovered && _hoverColor != null) {
      textColor = _hoverColor!;
    } else {
      textColor = textStyle.color ?? colorScheme.onSurface;
    }

    return TextButton(
      onPressed: widget.onPressed != null ? _onPressed : null,
      onHover: _onHover,
      style: TextButton.styleFrom(
        overlayColor: Colors.transparent,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // NAVIGATION TEXT
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: AnimatedDefaultTextStyle(
              duration: _animationDuration,
              curve: Curves.easeInOut,
              style: textStyle.copyWith(
                color: textColor,
                fontWeight:
                    widget.isActive ? FontWeight.w700 : textStyle.fontWeight,
              ),
              child: Text(
                widget.text.toUpperCase(),
              ),
            ),
          ),

          // ACTIVE INDICATOR
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: AnimatedScale(
              scale: widget.isActive ? 1.0 : 0.0,
              duration: _animationDuration,
              curve: Curves.easeInOutCubic,
              alignment: Alignment.center,
              child: AnimatedContainer(
                duration: _animationDuration,
                height: 2,
                decoration: BoxDecoration(
                  color: textColor,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
