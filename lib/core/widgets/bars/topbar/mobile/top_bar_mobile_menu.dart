import 'package:flutter/material.dart';

import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/theme/app_colors.dart';
import 'package:ramajana05/core/widgets/bars/topbar/mobile/top_bar_mobile_button.dart';
import 'package:ramajana05/core/widgets/language_switcher/language_pop_menu.dart';
import 'package:ramajana05/core/widgets/social_links_row.dart';

class TopBarMobileMenu extends StatelessWidget {
  final VoidCallback? onHomePressed;
  final VoidCallback? onAboutMePressed;
  final VoidCallback? onProjectPressed;
  final VoidCallback? onContactPressed;

  const TopBarMobileMenu({
    super.key,
    this.onHomePressed,
    this.onAboutMePressed,
    this.onProjectPressed,
    this.onContactPressed,
  });

  // ================================================
  // SHOW BOTTOM SHEET
  // ================================================

  static Future<void> show(
    BuildContext context, {
    VoidCallback? onHomePressed,
    VoidCallback? onAboutMePressed,
    VoidCallback? onProjectPressed,
    VoidCallback? onContactPressed,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: .55),
      isScrollControlled: true,
      builder: (sheetContext) {
        return TopBarMobileMenu(
          onHomePressed: onHomePressed,
          onAboutMePressed: onAboutMePressed,
          onProjectPressed: onProjectPressed,
          onContactPressed: onContactPressed,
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
      padding: const EdgeInsets.symmetric(vertical: 22),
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

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'NAVIGATION',
          style: TextStyle(
            color: colorScheme.primary,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 18),
        TopBarMobileButton(
          text: context.l10n.home.toUpperCase(),
          icon: Icons.home_outlined,
          onPressed: onHomePressed,
        ),
        TopBarMobileButton(
          text: context.l10n.aboutMe.toUpperCase(),
          icon: Icons.person_outline_rounded,
          onPressed: onAboutMePressed,
        ),
        TopBarMobileButton(
          text: context.l10n.projects.toUpperCase(),
          icon: Icons.grid_view_rounded,
          onPressed: onProjectPressed,
        ),
        TopBarMobileButton(
          text: context.l10n.contact.toUpperCase(),
          icon: Icons.mail_outline_rounded,
          onPressed: onContactPressed,
        ),
      ],
    );
  }

  // ================================================
  // LANGUAGE
  // ================================================

  Widget _buildLanguageSection(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Text(
          'LANGUAGE',
          style: TextStyle(
            color: colorScheme.onSurface.withValues(
              alpha: .45,
            ),
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.6,
          ),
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
    final colorScheme = Theme.of(context).colorScheme;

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
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                context.l10n.availableForOpportunities,
                style: TextStyle(
                  color: colorScheme.onSurface.withValues(
                    alpha: .55,
                  ),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.3,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'Stuttgart, Germany',
          style: TextStyle(
            color: colorScheme.onSurface.withValues(
              alpha: .35,
            ),
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 20),
        const Row(
          children: [
            SocialLinksRow(),
          ],
        ),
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
            24,
            12,
            24,
            28,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDragHandle(context),
              const SizedBox(height: 28),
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
