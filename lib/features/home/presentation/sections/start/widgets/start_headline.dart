import 'package:flutter/material.dart';

import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/theme/app_colors.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';
import 'package:ramajana05/features/home/presentation/widgets/text/glitch_rolling_text.dart';

class StartHeadline extends StatefulWidget {
  final double fontSize;

  const StartHeadline({
    super.key,
    required this.fontSize,
  });

  @override
  State<StartHeadline> createState() => _StartHeadlineState();
}

class _StartHeadlineState extends State<StartHeadline>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _pulseAnimation = _pulseController.drive(
      Tween<double>(
        begin: 0.65,
        end: 1.0,
      ),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    if (reduceMotion) {
      _pulseController.stop();
      _pulseController.value = 1;
    } else if (!_pulseController.isAnimating) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final words = [
      context.l10n.mobile.toUpperCase(),
      'CREATIVE',
      'FULLSTACK',
      'CURIOUS',
      'VERSATILE',
    ];

    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (reduceMotion)
          SizedBox(
            height: widget.fontSize * 1.15,
            child: _buildHeadlineLine(
              context,
              words.first,
            ),
          )
        else
          GlitchRollingText(
            words: words,
            height: widget.fontSize * 1.15,
            displayDuration: const Duration(
              milliseconds: 2500,
            ),
            transitionDuration: const Duration(
              milliseconds: 600,
            ),
            accentColor: const Color(0xFFC12676),
            secondaryColor: const Color(0xFF39D9DF),
            textBuilder: (word) {
              return _buildHeadlineLine(context, word);
            },
          ),
        _buildHeadlineLine(
          context,
          context.l10n.developer.toUpperCase(),
          showAccent: true,
        ),
      ],
    );
  }

  Widget _buildHeadlineLine(
    BuildContext context,
    String text, {
    bool showAccent = false,
  }) {
    final style = AppTextStyles.displayLarge(context).copyWith(
      fontSize: widget.fontSize,
      letterSpacing: -widget.fontSize * 0.04,
      height: 1.05,
    );

    return SizedBox(
      width: double.infinity,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: style,
            ),
            if (showAccent)
              FadeTransition(
                opacity: _pulseAnimation,
                child: Text(
                  '.',
                  style: style.copyWith(
                    color: AppColors.pink,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
