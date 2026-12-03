import 'package:flutter/material.dart';

import 'package:ramajana05/core/theme/app_spacing.dart';
import 'package:ramajana05/core/widgets/navigation/section_navigation_item.dart';
import 'package:ramajana05/features/home/controllers/home_section_controller.dart';

class HomeSectionNavigation extends StatelessWidget {
  final HomeSectionController controller;

  const HomeSectionNavigation({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: AppSpacing.sm,
      top: 0,
      bottom: 0,
      child: Center(
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, child) {
            return SectionScrollNavigation(
              sections: controller.sections,
              activeIndex: controller.activeIndex,
              onSelected: controller.scrollToIndex,
            );
          },
        ),
      ),
    );
  }
}
