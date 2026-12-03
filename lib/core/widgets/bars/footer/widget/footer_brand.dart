import 'package:flutter/material.dart';

import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/theme/app_spacing.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';

import 'footer_availability.dart';

class FooterBrand extends StatelessWidget {
  final bool isAvailable;

  const FooterBrand({
    super.key,
    this.isAvailable = true,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            children: [
              const TextSpan(
                text: 'RAMAJANA',
              ),
              TextSpan(
                text: '.',
                style: TextStyle(
                  color: colors.primary,
                ),
              ),
            ],
          ),
          style: AppTextStyles.titleLarge(context).copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        AppSpacing.vXS,
        Text(
          'Software Developer',
          style: AppTextStyles.bodySmall(context),
        ),
        AppSpacing.vMD,
        Text(
          context.l10n.footerDescription,
          style: AppTextStyles.bodySmall(context),
        ),
        AppSpacing.vLG,
        FooterAvailability(
          isAvailable: isAvailable,
        ),
      ],
    );
  }
}
