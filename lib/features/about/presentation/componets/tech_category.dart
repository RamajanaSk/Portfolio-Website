import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class TechCategory extends StatelessWidget {
  final String title;
  final List<String> items;

  const TechCategory({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.labelLarge(context).copyWith(
            color: textColor.withValues(alpha: 0.6),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: items.map((item) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Theme.of(context).dividerColor.withOpacity(0.2),
                ),
              ),
              child: Text(
                item,
                style: AppTextStyles.bodySmall(context).copyWith(
                  color: textColor,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
