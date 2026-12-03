import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class ContactItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const ContactItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final foreground = Theme.of(context).colorScheme.onSurface;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: foreground.withValues(alpha: .04),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: foreground.withValues(alpha: .08),
            ),
          ),
          child: Icon(
            icon,
            size: 18,
            color: foreground.withValues(alpha: .65),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.labelSmall(context).copyWith(
                  color: foreground.withValues(alpha: .28),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: AppTextStyles.labelLarge(context).copyWith(
                  color: foreground.withValues(alpha: .85),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
