import 'package:flutter/material.dart';

import 'package:ramajana05/core/controller/home_scroll_controller.dart';
import 'package:ramajana05/core/services/external_link_service.dart';
import 'package:ramajana05/core/widgets/divider/neon_section_divider.dart';
import 'package:ramajana05/core/widgets/responsive.dart/responsive_layout.dart';

import 'package:ramajana05/features/home/data/current_project_mapper.dart';
import 'package:ramajana05/features/home/presentation/sections/featured_work_section.dart';
import 'package:ramajana05/features/home/presentation/sections/github_currently_section.dart';
import 'package:ramajana05/features/home/presentation/sections/home_cta_section.dart';
import 'package:ramajana05/features/home/presentation/sections/start/start_section.dart';
import 'package:ramajana05/features/home/presentation/widgets/home_footer.dart';
import 'package:ramajana05/features/home/presentation/widgets/home_section_navigation.dart';

import '../controllers/home_section_controller.dart';

class Homescreen extends StatefulWidget {
  final String title;

  final VoidCallback onAboutMePressed;
  final VoidCallback? onContactPressed;

  final VoidCallback? onImprintPressed;
  final VoidCallback? onPrivacyPressed;

  const Homescreen({
    super.key,
    required this.title,
    required this.onAboutMePressed,
    this.onContactPressed,
    this.onImprintPressed,
    this.onPrivacyPressed,
  });

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  late final HomeSectionController _sectionController;

  ScrollController get _scrollController => HomeScrollController.controller;

  @override
  void initState() {
    super.initState();

    _sectionController = HomeSectionController(
      scrollController: _scrollController,
    );
  }

  @override
  void dispose() {
    _sectionController.dispose();

    super.dispose();
  }

  void _openContact() {
    final callback = widget.onContactPressed;

    if (callback != null) {
      callback();
    } else {
      ExternalLinkService.openEmail(context);
    }
  }

  Widget _section(
    HomeSection section,
    Widget child,
  ) {
    return KeyedSubtree(
      key: _sectionController.keyFor(section),
      child: child,
    );
  }

  Widget _buildStartSection() {
    return StartSection(
      onAboutMePressed: widget.onAboutMePressed,
      onGitHubPressed: () {
        ExternalLinkService.openGitHub(context);
      },
      onLinkedInPressed: () {
        ExternalLinkService.openLinkedIn(context);
      },
      onScrollDown: _sectionController.scrollToProjects,
    );
  }

  Widget _buildIntroduction(double viewportHeight) {
    final startSection = _buildStartSection();

    final desktopSection = SizedBox(
      width: double.infinity,
      height: viewportHeight,
      child: startSection,
    );

    return _section(
      HomeSection.introduction,
      ResponsiveLayout(
        mobile: startSection,
        desktop: desktopSection,
        largeDesktop: desktopSection,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final projects = CurrentProjectMapper.getProjects(
      context,
    );

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final showNavigation = constraints.maxWidth >= 900;

          return Stack(
            children: [
              SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildIntroduction(
                      constraints.maxHeight,
                    ),
                    const NeonSectionDivider(),
                    _section(
                      HomeSection.featuredWork,
                      const FeaturedWorkSection(),
                    ),
                    const NeonSectionDivider(),
                    _section(
                      HomeSection.currentlyBuilding,
                      GitHubCurrentlySection(
                        projects: projects,
                      ),
                    ),
                    const NeonSectionDivider(),
                    _section(
                      HomeSection.about,
                      const HomeCTASection(),
                    ),
                    const NeonSectionDivider(),
                    HomeFooter(
                      controller: _sectionController,
                      onAboutPressed: widget.onAboutMePressed,
                      onContactPressed: _openContact,
                      onImprintPressed: widget.onImprintPressed,
                      onPrivacyPressed: widget.onPrivacyPressed,
                    ),
                  ],
                ),
              ),
              if (showNavigation)
                HomeSectionNavigation(
                  controller: _sectionController,
                ),
            ],
          );
        },
      ),
    );
  }
}
