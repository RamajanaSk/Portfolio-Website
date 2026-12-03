import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_colors.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class FeaturedWorkFooter extends StatelessWidget {
  final VoidCallback onViewAllPressed;

  const FeaturedWorkFooter({
    super.key,
    required this.onViewAllPressed,
  });

  @override
  Widget build(BuildContext context) {
    final foreground = Theme.of(context).colorScheme.onSurface;

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 700;

        final description = Text(
          'From academic research to an independent mobile project.',
          style: AppTextStyles.bodySmall(context).copyWith(
            color: foreground.withValues(alpha: 0.5),
          ),
        );

        final button = TextButton(
          onPressed: onViewAllPressed,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.blue,
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'VIEW ALL PROJECTS',
                style: AppTextStyles.labelLarge(context),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_outward_rounded,
                size: 17,
              ),
            ],
          ),
        );

        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              description,
              const SizedBox(height: 12),
              button,
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: description),
            const SizedBox(width: 24),
            button,
          ],
        );
      },
    );
  }
}
