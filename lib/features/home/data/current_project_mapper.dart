import 'package:flutter/material.dart';

import 'package:ramajana05/core/theme/app_colors.dart';
import 'package:ramajana05/core/utils/color_utils.dart';
import 'package:ramajana05/data/dummyData.dart';

import 'domain/current_project.dart';

abstract final class CurrentProjectMapper {
  static List<CurrentProject> getProjects(
    BuildContext context,
  ) {
    final projects = getDummyProjects(context);

    final result = <CurrentProject>[];

    for (final project in projects) {
      switch (project.id) {
        case 'security-platform':
          result.add(
            CurrentProject(
              title: project.name,
              startedAt: project.startDate,
              previewAsset: project.bannerPreviewPicture,
              category: project.universityContext ?? 'Independent venture',
              description: project.shortDescription,
              icon: Icons.hub_outlined,
              accent: ColorUtils.fromHex(
                project.hexcolor,
                fallback: AppColors.pink,
              ),
              repositoryUrl: _normalizeUrl(
                project.githubUrl,
              ),
            ),
          );

        case 'edge-traffic-analysis':
          result.add(
            CurrentProject(
              title: project.name,
              startedAt: project.startDate,
              previewAsset: project.bannerPreviewPicture,
              category: project.universityContext ?? 'Research project',
              description: project.shortDescription,
              icon: Icons.radar_rounded,
              accent: ColorUtils.fromHex(
                project.hexcolor,
                fallback: AppColors.blue,
              ),
              repositoryUrl: _normalizeUrl(
                project.githubUrl,
              ),
            ),
          );
      }
    }

    return result;
  }

  static String? _normalizeUrl(String? url) {
    final value = url?.trim();

    return value == null || value.isEmpty ? null : value;
  }
}
