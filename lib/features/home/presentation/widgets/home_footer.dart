import 'package:flutter/material.dart';

import 'package:ramajana05/core/config/app_build_info.dart';
import 'package:ramajana05/core/constants/app_links.dart';
import 'package:ramajana05/core/services/external_link_service.dart';
import 'package:ramajana05/core/widgets/bars/footer/footer.dart';
import 'package:ramajana05/features/home/controllers/home_section_controller.dart';

class HomeFooter extends StatelessWidget {
  final HomeSectionController controller;

  final VoidCallback onAboutPressed;
  final VoidCallback onContactPressed;

  final VoidCallback? onImprintPressed;
  final VoidCallback? onPrivacyPressed;

  const HomeFooter({
    super.key,
    required this.controller,
    required this.onAboutPressed,
    required this.onContactPressed,
    this.onImprintPressed,
    this.onPrivacyPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Footer(
      onHomePressed: controller.scrollToTop,
      onAboutPressed: onAboutPressed,
      onProjectsPressed: controller.scrollToProjects,
      onContactPressed: onContactPressed,
      onBackToTopPressed: controller.scrollToTop,
      onDownloadCvPressed: () {
        ExternalLinkService.downloadCv(context);
      },
      onImprintPressed: onImprintPressed,
      onPrivacyPressed: onPrivacyPressed,
      githubUrl: AppLinks.github,
      isAvailable: true,
      version: _nonEmpty(AppBuildInfo.version),
      commitSha: _nonEmpty(AppBuildInfo.commitSha),
    );
  }

  String? _nonEmpty(String value) {
    return value.trim().isEmpty ? null : value;
  }
}
