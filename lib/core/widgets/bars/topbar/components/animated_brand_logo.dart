import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class AnimatedBrandLogo extends StatefulWidget {
  final bool isCollapsed;
  final VoidCallback? onTap;

  const AnimatedBrandLogo({
    super.key,
    required this.isCollapsed,
    this.onTap,
  });

  @override
  State<AnimatedBrandLogo> createState() => _AnimatedBrandLogoState();
}

class _AnimatedBrandLogoState extends State<AnimatedBrandLogo> {
  Timer? _colorTimer;
  int _colorIndex = 0;

  // ================================================
  // CONFIGURATION
  // ================================================

  static const _collapseDuration = Duration(milliseconds: 550);
  static const _colorDuration = Duration(milliseconds: 900);
  static const _fadeDuration = Duration(milliseconds: 350);

  static const _curve = Curves.easeInOutCubic;

  static const double _fontSize = 18;
  static const double _logoHeight = 44;
  static const double _letterSpacing = 1.2;
  static const double _nameSpacing = 7;
  static const double _dotSize = 5;
  static const double _dotSpacing = 7;

  static const List<Color> _brandColors = [
    Color(0xFFFF2D95),
    Color(0xFF8A2BE2),
    Color(0xFF00CFFF),
  ];

  // ================================================
  // LIFECYCLE
  // ================================================

  @override
  void initState() {
    super.initState();

    _colorTimer = Timer.periodic(
      const Duration(seconds: 5),
      (_) {
        if (!mounted) return;

        setState(() {
          _colorIndex = (_colorIndex + 1) % _brandColors.length;
        });
      },
    );
  }

  @override
  void dispose() {
    _colorTimer?.cancel();
    super.dispose();
  }

  // ================================================
  // BRAND TEXT
  // ================================================

  Widget _buildBrandText({
    required String text,
    required TextStyle style,
    required Color color,
  }) {
    return TweenAnimationBuilder<Color?>(
      tween: ColorTween(end: color),
      duration: _colorDuration,
      curve: _curve,
      builder: (context, animatedColor, child) {
        return Text(
          text,
          style: style.copyWith(
            color: animatedColor ?? color,
          ),
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.clip,
        );
      },
    );
  }

  // ================================================
  // COLLAPSING TEXT
  // ================================================

  Widget _buildCollapsingText({
    required String text,
    required TextStyle style,
    required Color color,
  }) {
    return ClipRect(
      child: AnimatedAlign(
        duration: _collapseDuration,
        curve: _curve,
        alignment: Alignment.centerRight,
        widthFactor: widget.isCollapsed ? 0.0 : 1.0,
        child: AnimatedOpacity(
          duration: _fadeDuration,
          curve: Curves.easeInOut,
          opacity: widget.isCollapsed ? 0.0 : 1.0,
          child: _buildBrandText(
            text: text,
            style: style,
            color: color,
          ),
        ),
      ),
    );
  }

  // ================================================
  // ACCENT DOT
  // ================================================

  Widget _buildAccentDot(Color accentColor) {
    return Padding(
      padding: const EdgeInsets.only(
        left: _dotSpacing,
      ),
      child: AnimatedContainer(
        duration: _colorDuration,
        curve: _curve,
        width: _dotSize,
        height: _dotSize,
        decoration: BoxDecoration(
          color: accentColor,
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  // ================================================
  // BUILD
  // ================================================

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final primaryColor = colorScheme.onSurface;
    final accentColor = _brandColors[_colorIndex];

    // One shared text style for every letter.
    final brandStyle = AppTextStyles.topBarTextButton(context).copyWith(
      fontSize: _fontSize,
      fontWeight: FontWeight.w700,
      letterSpacing: _letterSpacing,
      height: 1.0,
    );

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          height: _logoHeight,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // R — always visible
              _buildBrandText(
                text: 'R',
                style: brandStyle,
                color: primaryColor,
              ),

              // AMAJANA — collapses
              _buildCollapsingText(
                text: 'AMAJANA',
                style: brandStyle,
                color: primaryColor,
              ),

              // Animated spacing
              AnimatedContainer(
                duration: _collapseDuration,
                curve: _curve,
                width: widget.isCollapsed ? 0 : _nameSpacing,
              ),

              // S — always visible
              _buildBrandText(
                text: 'S',
                style: brandStyle,
                color: accentColor,
              ),

              // KOPLJAK — collapses
              _buildCollapsingText(
                text: 'KOPLJAK',
                style: brandStyle,
                color: accentColor,
              ),

              // Accent dot
              _buildAccentDot(accentColor),
            ],
          ),
        ),
      ),
    );
  }
}
