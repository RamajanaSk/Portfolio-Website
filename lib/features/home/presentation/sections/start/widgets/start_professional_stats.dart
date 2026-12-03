import 'package:flutter/material.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class StartProfessionalStats extends StatelessWidget {
  final Color? accentColor;

  const StartProfessionalStats({
    super.key,
    this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final accent = accentColor ?? colorScheme.primary;

    final stats = [
      (
        label: 'EXPERIENCE',
        value: '2.5 YEARS',
        description: 'Industry experience',
      ),
      (
        label: 'EDUCATION',
        value: 'B.Sc. / M.Sc.',
        description: 'Master\'s in progress',
      ),
      (
        label: 'ACHIEVEMENT',
        value: '1.0',
        description: 'Bachelor\'s thesis grade',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 480;
        final columns = isMobile ? 2 : 3;
        const spacing = 24.0;

        final itemWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Divider(
              height: 1,
              thickness: 1,
              color: colorScheme.onSurface.withValues(
                alpha: 0.10,
              ),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: spacing,
              runSpacing: 24,
              children: stats.map((stat) {
                return SizedBox(
                  width: itemWidth,
                  child: _buildStat(
                    context,
                    accent: accent,
                    label: stat.label,
                    value: stat.value,
                    description: stat.description,
                  ),
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStat(
    BuildContext context, {
    required Color accent,
    required String label,
    required String value,
    required String description,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.labelSmall(context).copyWith(
            color: accent,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          description,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurface.withValues(
              alpha: 0.6,
            ),
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
