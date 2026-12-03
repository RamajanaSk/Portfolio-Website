import 'package:flutter/material.dart';

import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/navigation/navigation_item.dart';
import 'package:ramajana05/core/theme/app_colors.dart';
import 'package:ramajana05/core/theme/app_spacing.dart';
import 'package:ramajana05/core/theme/app_text_styles.dart';
import 'package:ramajana05/core/widgets/bars/topbar/mobile/top_bar_mobile_button.dart';
import 'package:ramajana05/core/widgets/language_switcher/language_pop_menu.dart';
import 'package:ramajana05/core/widgets/social_links_row.dart';

class TopBarMobileMenu extends StatelessWidget {
  final ValueChanged<NavigationItem>? onNavigate;

  const TopBarMobileMenu({
    super.key,
    this.onNavigate,
  });

  // ================================================
  // SHOW BOTTOM SHEET
  // ================================================

  static Future<void> show(
    BuildContext context, {
    ValueChanged<NavigationItem>? onNavigate,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: .55),
      isScrollControlled: true,
      builder: (sheetContext) {
        return TopBarMobileMenu(
          onNavigate: onNavigate,
        );
      },
    );
  }

  // ================================================
  // DRAG HANDLE
  // ================================================

  Widget _buildDragHandle(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Container(
        width: 42,
        height: 4,
        decoration: BoxDecoration(
          color: colorScheme.onSurface.withValues(
            alpha: .18,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  // ================================================
  // DIVIDER
  // ================================================

  Widget _buildDivider(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.lg,
      ),
      child: Divider(
        color: colorScheme.onSurface.withValues(
          alpha: .08,
        ),
        height: 1,
      ),
    );
  }

  // ================================================
  // NAVIGATION
  // ================================================

  Widget _buildNavigation(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final items = NavigationItem.mobileItems;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.navigation.toUpperCase(),
          style: AppTextStyles.labelSmall(context).copyWith(
            color: colorScheme.primary,
          ),
        ),
        AppSpacing.vMD,
        for (final item in items)
          TopBarMobileButton(
            text: item.label(context).toUpperCase(),
            icon: item.icon,
            onPressed: onNavigate == null ? null : () => onNavigate?.call(item),
          ),
      ],
    );
  }

  // ================================================
  // LANGUAGE
  // ================================================

  Widget _buildLanguageSection(BuildContext context) {
    return Row(
      children: [
        Text(
          'LANGUAGE',
          style: AppTextStyles.labelSmall(context),
        ),
        const Spacer(),
        const LanguagePopupMenu(),
      ],
    );
  }

  // ================================================
  // AVAILABILITY
  // ================================================

  Widget _buildAvailability(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                color: AppColors.pink,
                shape: BoxShape.circle,
              ),
            ),
            AppSpacing.hSM,
            Flexible(
              child: Text(
                context.l10n.availableForOpportunities,
                style: AppTextStyles.labelSmall(context),
              ),
            ),
          ],
        ),
        AppSpacing.vXS,
        Text(
          context.l10n.stuttgartGermany,
          style: AppTextStyles.bodySmall(context),
        ),
        AppSpacing.vLG,
        const SocialLinksRow(),
      ],
    );
  }

  // ================================================
  // BUILD
  // ================================================

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(24),
        ),
        border: Border(
          top: BorderSide(
            color: colorScheme.onSurface.withValues(
              alpha: .08,
            ),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDragHandle(context),
              AppSpacing.vXL,
              _buildNavigation(context),
              _buildDivider(context),
              _buildLanguageSection(context),
              _buildDivider(context),
              _buildAvailability(context),
            ],
          ),
        ),
      ),
    );
  }
}
