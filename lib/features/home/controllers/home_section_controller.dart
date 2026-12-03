import 'package:flutter/material.dart';

import 'package:ramajana05/core/theme/app_colors.dart';
import 'package:ramajana05/core/widgets/navigation/section_navigation_item.dart';

enum HomeSection {
  introduction,
  featuredWork,
  currentlyBuilding,
  about,
}

class HomeSectionController extends ChangeNotifier {
  final ScrollController scrollController;

  HomeSectionController({
    required this.scrollController,
  }) {
    scrollController.addListener(_updateActiveSection);
  }

  static const _purple = Color(0xFFAD8BF5);
  static const _orange = Color(0xFFE5AD66);

  final Map<HomeSection, GlobalKey> _sectionKeys = {
    for (final section in HomeSection.values) section: GlobalKey(),
  };

  HomeSection _activeSection = HomeSection.introduction;

  bool _isNavigating = false;
  bool _isDisposed = false;

  int _navigationRequest = 0;

  HomeSection get activeSection => _activeSection;

  int get activeIndex => _activeSection.index;

  GlobalKey keyFor(HomeSection section) {
    return _sectionKeys[section]!;
  }

  List<SectionNavigationItem> get sections => [
        SectionNavigationItem(
          number: '01',
          label: 'Introduction',
          key: keyFor(HomeSection.introduction),
          color: AppColors.pink,
        ),
        SectionNavigationItem(
          number: '02',
          label: 'Featured Work',
          key: keyFor(HomeSection.featuredWork),
          color: AppColors.blue,
        ),
        SectionNavigationItem(
          number: '03',
          label: 'Currently Building',
          key: keyFor(HomeSection.currentlyBuilding),
          color: _purple,
        ),
        SectionNavigationItem(
          number: '04',
          label: 'About',
          key: keyFor(HomeSection.about),
          color: _orange,
        ),
      ];

  // ================================================
  // PUBLIC NAVIGATION
  // ================================================

  Future<void> scrollToTop() {
    return scrollToSection(HomeSection.introduction);
  }

  Future<void> scrollToProjects() {
    return scrollToSection(HomeSection.featuredWork);
  }

  Future<void> scrollToAbout() {
    return scrollToSection(HomeSection.about);
  }

  Future<void> scrollToCurrentProjects() {
    return scrollToSection(HomeSection.currentlyBuilding);
  }

  Future<void> scrollToIndex(int index) async {
    if (index < 0 || index >= HomeSection.values.length) {
      return;
    }

    await scrollToSection(
      HomeSection.values[index],
    );
  }

  // ================================================
  // SCROLL ANIMATION
  // ================================================

  Future<void> scrollToSection(
    HomeSection section,
  ) async {
    if (_isDisposed) return;

    final targetContext = keyFor(section).currentContext;

    if (targetContext == null) return;

    final request = ++_navigationRequest;

    _isNavigating = true;
    _setActiveSection(section);

    final reduceMotion = MediaQuery.disableAnimationsOf(targetContext);

    try {
      await Scrollable.ensureVisible(
        targetContext,
        duration:
            reduceMotion ? Duration.zero : const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
        alignment: 0.02,
      );
    } finally {
      if (!_isDisposed && request == _navigationRequest) {
        _isNavigating = false;
        _updateActiveSection();
      }
    }
  }

  // ================================================
  // ACTIVE SECTION DETECTION
  // ================================================

  void _updateActiveSection() {
    if (_isDisposed || _isNavigating) return;

    HomeSection? visibleSection;

    double nearestDistance = double.infinity;

    for (final section in HomeSection.values) {
      final context = keyFor(section).currentContext;

      if (context == null || !context.mounted) {
        continue;
      }

      final renderObject = context.findRenderObject();

      if (renderObject is! RenderBox ||
          !renderObject.attached ||
          !renderObject.hasSize) {
        continue;
      }

      final viewportHeight = MediaQuery.sizeOf(context).height;

      final targetY = viewportHeight * 0.25;

      final position = renderObject.localToGlobal(
        Offset.zero,
      );

      final sectionTop = position.dy;

      final sectionBottom = sectionTop + renderObject.size.height;

      final double distance;

      if (targetY < sectionTop) {
        distance = sectionTop - targetY;
      } else if (targetY > sectionBottom) {
        distance = targetY - sectionBottom;
      } else {
        distance = 0;
      }

      if (distance < nearestDistance) {
        nearestDistance = distance;
        visibleSection = section;
      }
    }

    if (visibleSection != null) {
      _setActiveSection(visibleSection);
    }
  }

  void _setActiveSection(HomeSection section) {
    if (_activeSection == section || _isDisposed) {
      return;
    }

    _activeSection = section;

    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;

    scrollController.removeListener(
      _updateActiveSection,
    );

    super.dispose();
  }
}
