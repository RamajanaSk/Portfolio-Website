import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:ramajana05/core/constants/app_links.dart';

abstract final class ExternalLinkService {
  static Future<void> open(
    BuildContext context,
    String url, {
    LaunchMode mode = LaunchMode.externalApplication,
  }) async {
    try {
      final uri = Uri.parse(url);

      final opened = await launchUrl(
        uri,
        mode: mode,
      );

      if (!opened && context.mounted) {
        _showError(context);
      }
    } catch (_) {
      if (!context.mounted) return;

      _showError(context);
    }
  }

  static Future<void> openGitHub(
    BuildContext context,
  ) {
    return open(context, AppLinks.github);
  }

  static Future<void> openLinkedIn(
    BuildContext context,
  ) {
    return open(context, AppLinks.linkedin);
  }

  static Future<void> openEmail(
    BuildContext context,
  ) {
    final uri = Uri(
      scheme: 'mailto',
      path: AppLinks.email,
    );

    return open(context, uri.toString());
  }

  static Future<void> downloadCv(
    BuildContext context,
  ) {
    final uri = Uri.base.resolve(AppLinks.github);

    return open(
      context,
      uri.toString(),
      mode: LaunchMode.platformDefault,
    );
  }

  static void _showError(BuildContext context) {
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      const SnackBar(
        content: Text('Could not open link.'),
      ),
    );
  }
}
