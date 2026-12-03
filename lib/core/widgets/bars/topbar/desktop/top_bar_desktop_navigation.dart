import 'package:flutter/material.dart';

import 'package:ramajana05/core/extensions/localization_extension.dart';
import 'package:ramajana05/core/widgets/bars/topbar/desktop/top_bar_button.dart';
import 'package:ramajana05/core/widgets/bars/topbar/models/top_bar_page.dart';
import 'package:ramajana05/core/widgets/language_switcher/language_pop_menu.dart';

class TopBarDesktopNavigation extends StatelessWidget {
  final VoidCallback? onHomePressed;
  final VoidCallback? onProjectPressed;
  final VoidCallback? onContactPressed;

  final TopBarPage? activePage;

  const TopBarDesktopNavigation({
    super.key,
    this.onHomePressed,
    this.onProjectPressed,
    this.onContactPressed,
    this.activePage,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TopBarButton(
          text: context.l10n.home,
          onPressed: onHomePressed,
          isActive: activePage == TopBarPage.home,
        ),
        const SizedBox(width: 3),
        TopBarButton(
          text: context.l10n.projects,
          onPressed: onProjectPressed,
          isActive: activePage == TopBarPage.projects,
        ),
        const SizedBox(width: 3),
        TopBarButton(
          text: context.l10n.contact,
          onPressed: onContactPressed,
          isActive: activePage == TopBarPage.contact,
        ),
        const SizedBox(width: 10),
        Container(
          width: 1,
          height: 22,
          color: colorScheme.onSurface.withValues(
            alpha: .10,
          ),
        ),
        const SizedBox(width: 10),
        const LanguagePopupMenu(),
      ],
    );
  }
}
