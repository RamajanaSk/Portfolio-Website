import 'package:flutter/material.dart';

import 'package:ramajana05/core/theme/app_spacing.dart';
import 'package:ramajana05/core/navigation/navigation_item.dart';
import 'package:ramajana05/core/widgets/bars/topbar/desktop/top_bar_button.dart';
import 'package:ramajana05/core/widgets/language_switcher/language_pop_menu.dart';

class TopBarDesktopNavigation extends StatelessWidget {
  final ValueChanged<NavigationItem>? onNavigate;
  final NavigationItem? activePage;

  const TopBarDesktopNavigation({
    super.key,
    this.onNavigate,
    this.activePage,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final items = NavigationItem.desktopItems;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final item in items) ...[
          if (item != items.first) AppSpacing.hXXS,
          TopBarButton(
            text: item.label(context),
            onPressed: onNavigate == null ? null : () => onNavigate!(item),
            isActive: activePage == item,
          ),
        ],
        AppSpacing.hSM,
        Container(
          width: 1,
          height: 24,
          color: colorScheme.onSurface.withValues(
            alpha: 0.10,
          ),
        ),
        AppSpacing.hSM,
        const LanguagePopupMenu(),
      ],
    );
  }
}
