import 'package:flutter/material.dart';

import 'package:ramajana05/core/theme/app_spacing.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';
import 'package:ramajana05/core/extensions/localization_extension.dart';

import 'footer_link.dart';

class FooterBottomBar extends StatelessWidget {
  final String? version;
  final String? commitSha;

  final VoidCallback? onBackToTopPressed;
  final VoidCallback? onImprintPressed;
  final VoidCallback? onPrivacyPressed;

  const FooterBottomBar({
    super.key,
    this.version,
    this.commitSha,
    this.onBackToTopPressed,
    this.onImprintPressed,
    this.onPrivacyPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final textStyle = AppTextStyles.bodySmall(context).copyWith(
      color: colors.onSurface.withValues(alpha: 0.55),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '© ${DateTime.now().year} Ramajana Skopljak',
                    style: textStyle,
                  ),
                  AppSpacing.vXXS,
                  Text(
                    'Designed & developed by me.',
                    style: textStyle,
                  ),
                ],
              ),
            ),
            if (onBackToTopPressed != null) ...[
              AppSpacing.hMD,
              _buildBackToTopButton(context),
            ],
          ],
        ),
        AppSpacing.vLG,
        Wrap(
          spacing: AppSpacing.lg,
          runSpacing: AppSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              context.l10n.builtWithFlutter,
              style: textStyle,
            ),
            if (version != null || commitSha != null) _buildVersion(context),
            if (onImprintPressed != null)
              FooterLink(
                label: 'Impressum',
                onPressed: onImprintPressed,
              ),
            if (onPrivacyPressed != null)
              FooterLink(
                label: 'Datenschutz',
                onPressed: onPrivacyPressed,
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildVersion(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final buildInfo = [
      if (version != null) version!,
      if (commitSha != null) commitSha!,
    ].join(' · ');

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.commit_rounded,
          size: 16,
          color: colors.onSurface.withValues(alpha: 0.5),
        ),
        AppSpacing.hXS,
        Text(
          buildInfo,
          style: AppTextStyles.labelSmall(context).copyWith(
            color: colors.onSurface.withValues(alpha: 0.55),
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }

  Widget _buildBackToTopButton(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return IconButton(
      onPressed: onBackToTopPressed,
      tooltip: 'Back to top',
      style: IconButton.styleFrom(
        foregroundColor: colors.onSurface,
        minimumSize: const Size(48, 48),
        side: BorderSide(
          color: colors.onSurface.withValues(alpha: 0.12),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      icon: const Icon(
        Icons.arrow_upward_rounded,
        size: 20,
      ),
    );
  }
}
