import 'package:flutter/material.dart';
import 'package:ramajana05/core/extensions/localization_extension.dart';

enum NavigationItem {
  home('/'),
  about('/about'),
  projects('/projects'),
  contact('/contact');

  final String route;

  const NavigationItem(this.route);

  // ================================================
  // MENU CONFIGURATION
  // ================================================

  static const desktopItems = [
    home,
    projects,
    contact,
  ];

  static const mobileItems = [
    home,
    about,
    projects,
    contact,
  ];

  static const footerItems = [
    home,
    about,
    projects,
    contact,
  ];

  // ================================================
  // LOCALIZATION
  // ================================================

  String label(BuildContext context) {
    return switch (this) {
      NavigationItem.home => context.l10n.home,
      NavigationItem.about => context.l10n.aboutMe,
      NavigationItem.projects => context.l10n.projects,
      NavigationItem.contact => context.l10n.contact,
    };
  }

  // ================================================
  // ICONS
  // ================================================

  IconData get icon {
    return switch (this) {
      NavigationItem.home => Icons.home_outlined,
      NavigationItem.about => Icons.person_outline_rounded,
      NavigationItem.projects => Icons.grid_view_rounded,
      NavigationItem.contact => Icons.mail_outline_rounded,
    };
  }

  // ================================================
  // ROUTE DETECTION
  // ================================================

  static NavigationItem? fromPath(String path) {
    for (final item in values) {
      if (path == item.route) {
        return item;
      }

      if (item != home && path.startsWith('${item.route}/')) {
        return item;
      }
    }

    return null;
  }
}
