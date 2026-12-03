import 'package:flutter/material.dart';
import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

class ProjectInfoCard extends StatelessWidget {
  final String technologies;
  final String description;
  final String role;
  final String outcome;
  final DateTime startDate;
  final DateTime? endDate;

  const ProjectInfoCard({
    super.key,
    required this.technologies,
    required this.description,
    required this.role,
    required this.outcome,
    required this.startDate,
    this.endDate,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.technologiesPlatform,
          style: AppTextStyles.headlineSmall(context),
        ),
        const SizedBox(height: 16),
        _buildRow(
          context,
          l10n.description,
          description,
        ),
        const SizedBox(height: 16),
        _buildRow(
          context,
          l10n.roleAndContribution,
          role,
        ),
        if (outcome.isNotEmpty) ...[
          const SizedBox(height: 16),
          _buildRow(
            context,
            l10n.outcome,
            outcome,
          ),
        ],
        const SizedBox(height: 16),
        _buildRow(
          context,
          l10n.timePeriod,
          _formatDateRange(startDate, endDate),
        ),
      ],
    );
  }

  Widget _buildRow(
    BuildContext context,
    String title,
    String value,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: '$title ',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: colors.onSurface,
            ),
          ),
          TextSpan(text: value),
        ],
      ),
      style: AppTextStyles.bodySmall(context),
    );
  }

  String _formatDateRange(DateTime start, DateTime? end) {
    final startLabel = '${start.month}/${start.year}';
    final endLabel = end == null ? 'NOW' : '${end.month}/${end.year}';

    return '$startLabel – $endLabel';
  }
}
