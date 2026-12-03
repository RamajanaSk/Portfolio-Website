import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class StartExpertiseTags extends StatelessWidget {
  final List<String> technologies;

  const StartExpertiseTags({
    super.key,
    this.technologies = const [
      'Flutter',
      'Android',
      'Java',
      'Fullstack',
      'Applied Research',
    ],
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: technologies.map((technology) {
        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: colorScheme.onSurface.withValues(
              alpha: 0.025,
            ),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: colorScheme.onSurface.withValues(
                alpha: 0.12,
              ),
            ),
          ),
          child: Text(
            technology,
            style: AppTextStyles.labelSmall(context).copyWith(
              color: colorScheme.onSurface.withValues(
                alpha: 0.8,
              ),
              fontWeight: FontWeight.w500,
              letterSpacing: 0.2,
            ),
          ),
        );
      }).toList(),
    );
  }
}
