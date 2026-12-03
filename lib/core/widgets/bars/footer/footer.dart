import 'package:flutter/material.dart';
import 'package:ramajana05/core/navigation/navigation_item.dart';
import 'package:ramajana05/core/widgets/bars/footer/widget/footer_bottom_bar.dart';
import 'package:ramajana05/core/widgets/bars/footer/widget/footer_brand.dart';
import 'package:ramajana05/core/widgets/bars/footer/widget/footer_column.dart';
import 'package:ramajana05/core/widgets/bars/footer/widget/footer_link.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/theme/app_spacing.dart';
import 'package:ramajana05/core/widgets/social_links_row.dart';

class Footer extends StatelessWidget {
  final VoidCallback? onHomePressed;
  final VoidCallback? onAboutPressed;
  final VoidCallback? onProjectsPressed;
  final VoidCallback? onContactPressed;
  final VoidCallback? onDownloadCvPressed;
  final VoidCallback? onBackToTopPressed;
  final VoidCallback? onImprintPressed;
  final VoidCallback? onPrivacyPressed;

  final String? githubUrl;
  final String? version;
  final String? commitSha;

  final bool isAvailable;

  const Footer({
    super.key,
    this.onHomePressed,
    this.onAboutPressed,
    this.onProjectsPressed,
    this.onContactPressed,
    this.onDownloadCvPressed,
    this.onBackToTopPressed,
    this.onImprintPressed,
    this.onPrivacyPressed,
    this.githubUrl,
    this.version,
    this.commitSha,
    this.isAvailable = true,
  });

  static const _email = 'ramajana1205@aol.com';

  Future<void> _openEmail() async {
    await launchUrl(
      Uri(
        scheme: 'mailto',
        path: _email,
      ),
    );
  }

  Future<void> _openGitHub() async {
    if (githubUrl == null) return;

    await launchUrl(
      Uri.parse(githubUrl!),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(
          top: BorderSide(
            color: colors.onSurface.withValues(alpha: 0.08),
          ),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;

          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? AppSpacing.md : AppSpacing.xxl,
              vertical: isMobile ? AppSpacing.xxl : AppSpacing.xxxl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildContent(context),
                AppSpacing.vXXL,
                const Center(
                  child: SocialLinksRow(),
                ),
                AppSpacing.vXL,
                _buildDivider(context),
                AppSpacing.vLG,
                FooterBottomBar(
                  version: version,
                  commitSha: commitSha,
                  onBackToTopPressed: onBackToTopPressed,
                  onImprintPressed: onImprintPressed,
                  onPrivacyPressed: onPrivacyPressed,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final sections = <Widget>[
      FooterBrand(
        isAvailable: isAvailable,
      ),
      FooterColumn(
        title: context.l10n.navigation,
        children: NavigationItem.values.map((item) {
          return FooterLink(
            label: item.label(context),
            onPressed: switch (item) {
              NavigationItem.home => onHomePressed,
              NavigationItem.about => onAboutPressed,
              NavigationItem.projects => onProjectsPressed,
              NavigationItem.contact => onContactPressed,
            },
          );
        }).toList(),
      ),
      FooterColumn(
        title: 'Resources',
        children: [
          FooterLink(
            label: 'Download CV',
            icon: Icons.download_rounded,
            onPressed: onDownloadCvPressed,
          ),
          FooterLink(
            label: 'GitHub',
            icon: Icons.north_east_rounded,
            onPressed: githubUrl != null ? _openGitHub : null,
          ),
          FooterLink(
            label: 'Featured Projects',
            onPressed: onProjectsPressed,
          ),
        ],
      ),
      FooterColumn(
        title: context.l10n.contact,
        children: [
          FooterLink(
            label: _email,
            onPressed: _openEmail,
          ),
          FooterLink(
            label: context.l10n.stuttgartGermany,
          ),
        ],
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final columnCount = width >= 1000
            ? 4
            : width >= 500
                ? 2
                : 1;

        const spacing = AppSpacing.xl;

        final columnWidth = (width - spacing * (columnCount - 1)) / columnCount;

        return Wrap(
          spacing: spacing,
          runSpacing: AppSpacing.xxl,
          children: sections.map((section) {
            return SizedBox(
              width: columnWidth,
              child: section,
            );
          }).toList(),
        );
      },
    );
  }

  Widget _buildDivider(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08),
    );
  }
}
