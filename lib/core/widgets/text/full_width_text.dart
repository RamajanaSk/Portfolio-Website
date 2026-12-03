import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class FullWidthText extends StatelessWidget {
  final String text;

  const FullWidthText({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isMobile = MediaQuery.sizeOf(context).width < 700;

    return SizedBox(
      width: double.infinity,
      height: isMobile ? 150 : 210,
      child: Stack(
        clipBehavior: Clip.hardEdge,
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: isMobile ? -25 : -45,
            child: IgnorePointer(
              child: Text(
                text.toUpperCase(),
                maxLines: 1,
                softWrap: false,
                textAlign: TextAlign.center,
                overflow: TextOverflow.visible,
                style: AppTextStyles.decorativeDisplay(context).copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.025),
                  fontSize: isMobile ? 90 : 170,
                  letterSpacing: isMobile ? -3 : -7,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
