import 'package:flutter/material.dart';

import 'package:ramajana05/core/controller/home_scroll_controller.dart';
import 'package:ramajana05/core/widgets/bars/topbar/components/animated_brand_logo.dart';
import 'package:ramajana05/core/widgets/bars/topbar/components/top_bar_background.dart';
import 'package:ramajana05/core/widgets/bars/topbar/desktop/top_bar_desktop_navigation.dart';
import 'package:ramajana05/core/widgets/bars/topbar/mobile/top_bar_menu_button.dart';
import 'package:ramajana05/core/widgets/bars/topbar/mobile/top_bar_mobile_menu.dart';

class TopBar extends StatefulWidget implements PreferredSizeWidget {
  final String title;

  final VoidCallback? onBack;
  final VoidCallback? onHomePressed;
  final VoidCallback? onAboutMePressed;
  final VoidCallback? onProjectPressed;
  final VoidCallback? onContactPressed;

  final VoidCallback? onGermanPressed;
  final VoidCallback? onEnglishPressed;

  final bool isDropdownVisible;
  final bool isEnglish;

  final ScrollController? scrollController;

  const TopBar({
    super.key,
    required this.title,
    this.onBack,
    this.onHomePressed,
    this.onAboutMePressed,
    this.onProjectPressed,
    this.onContactPressed,
    this.onGermanPressed,
    this.onEnglishPressed,
    required this.isDropdownVisible,
    required this.isEnglish,
    this.scrollController,
  });

  @override
  State<TopBar> createState() => _TopBarState();

  @override
  Size get preferredSize => const Size.fromHeight(72);
}

class _TopBarState extends State<TopBar> with SingleTickerProviderStateMixin {
  // ================================================
  // CONFIGURATION
  // ================================================

  static const double _height = 72;
  static const double _mobileBreakpoint = 700;
  static const double _scrollThreshold = 70;

  static const double _mobilePadding = 20;
  static const double _desktopPadding = 40;

  static const _introDuration = Duration(
    milliseconds: 750,
  );

  // ================================================
  // STATE
  // ================================================

  late final AnimationController _introController;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _fadeAnimation;

  bool _isScrolled = false;

  ScrollController get _scrollController =>
      widget.scrollController ?? HomeScrollController.controller;

  // ================================================
  // LIFECYCLE
  // ================================================

  @override
  void initState() {
    super.initState();

    _initializeAnimations();

    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      _onScroll();
      _introController.forward();
    });
  }

  @override
  void didUpdateWidget(covariant TopBar oldWidget) {
    super.didUpdateWidget(oldWidget);

    final oldController =
        oldWidget.scrollController ?? HomeScrollController.controller;

    final newController = _scrollController;

    if (oldController != newController) {
      oldController.removeListener(_onScroll);
      newController.addListener(_onScroll);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      _onScroll();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _introController.dispose();

    super.dispose();
  }

  // ================================================
  // ANIMATIONS
  // ================================================

  void _initializeAnimations() {
    _introController = AnimationController(
      vsync: this,
      duration: _introDuration,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(-0.35, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _introController,
        curve: Curves.easeOutCubic,
      ),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _introController,
      curve: const Interval(
        0.1,
        1,
        curve: Curves.easeOut,
      ),
    );
  }

  // ================================================
  // SCROLL DETECTION
  // ================================================

  void _onScroll() {
    if (!mounted) return;

    final controller = _scrollController;

    final shouldCollapse = controller.hasClients &&
        controller.positions.any(
          (position) => position.pixels > _scrollThreshold,
        );

    if (_isScrolled == shouldCollapse) return;

    setState(() {
      _isScrolled = shouldCollapse;
    });
  }

  // ================================================
  // MOBILE MENU
  // ================================================

  void _openMobileMenu() {
    TopBarMobileMenu.show(
      context,
      onHomePressed: widget.onHomePressed,
      onAboutMePressed: widget.onAboutMePressed,
      onProjectPressed: widget.onProjectPressed,
      onContactPressed: widget.onContactPressed,
    );
  }

  // ================================================
  // BRAND LOGO
  // ================================================

  Widget _buildBrandLogo() {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: AnimatedBrandLogo(
          isCollapsed: _isScrolled,
          onTap: widget.onHomePressed,
        ),
      ),
    );
  }

  // ================================================
  // BUILD
  // ================================================

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < _mobileBreakpoint;

    return TopBarBackground(
      isScrolled: _isScrolled,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: _height,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? _mobilePadding : _desktopPadding,
            ),
            child: Row(
              children: [
                _buildBrandLogo(),
                const Spacer(),
                if (isMobile)
                  TopBarMenuButton(
                    onPressed: _openMobileMenu,
                  )
                else
                  TopBarDesktopNavigation(
                    onHomePressed: widget.onHomePressed,
                    onProjectPressed: widget.onProjectPressed,
                    onContactPressed: widget.onContactPressed,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
