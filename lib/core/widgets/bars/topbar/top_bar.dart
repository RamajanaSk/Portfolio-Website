import 'package:flutter/material.dart';

import 'package:ramajana05/core/navigation/navigation_item.dart';
import 'package:ramajana05/core/theme/app_spacing.dart';

import 'package:ramajana05/core/widgets/bars/topbar/components/animated_brand_logo.dart';
import 'package:ramajana05/core/widgets/bars/topbar/components/top_bar_background.dart';
import 'package:ramajana05/core/widgets/bars/topbar/desktop/top_bar_desktop_navigation.dart';
import 'package:ramajana05/core/widgets/bars/topbar/mobile/top_bar_menu_button.dart';
import 'package:ramajana05/core/widgets/bars/topbar/mobile/top_bar_mobile_menu.dart';

class TopBar extends StatefulWidget implements PreferredSizeWidget {
  final ValueChanged<NavigationItem>? onNavigate;
  final NavigationItem? activePage;
  final bool isScrolled;

  static const double height = 72;

  const TopBar({
    super.key,
    this.onNavigate,
    this.activePage,
    this.isScrolled = false,
  });

  @override
  State<TopBar> createState() => _TopBarState();

  @override
  Size get preferredSize => const Size.fromHeight(height);
}

class _TopBarState extends State<TopBar> with SingleTickerProviderStateMixin {
  // ================================================
  // CONFIGURATION
  // ================================================

  static const double _mobileBreakpoint = 700;

  static const _introDuration = Duration(
    milliseconds: 750,
  );

  // ================================================
  // STATE
  // ================================================

  late final AnimationController _introController;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _fadeAnimation;

  // ================================================
  // LIFECYCLE
  // ================================================

  @override
  void initState() {
    super.initState();

    _initializeAnimations();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      if (MediaQuery.disableAnimationsOf(context)) {
        _introController.value = 1;
      } else {
        _introController.forward();
      }
    });
  }

  @override
  void dispose() {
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
      _introController.drive(
        CurveTween(
          curve: Curves.easeOutCubic,
        ),
      ),
    );

    _fadeAnimation = _introController.drive(
      CurveTween(
        curve: const Interval(
          0.1,
          1,
          curve: Curves.easeOut,
        ),
      ),
    );
  }

  // ================================================
  // MOBILE MENU
  // ================================================

  void _openMobileMenu() {
    TopBarMobileMenu.show(
      context,
      onNavigate: widget.onNavigate,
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
          isCollapsed: widget.isScrolled,
          onTap: widget.onNavigate == null
              ? null
              : () => widget.onNavigate?.call(
                    NavigationItem.home,
                  ),
        ),
      ),
    );
  }

  // ================================================
  // NAVIGATION
  // ================================================

  Widget _buildNavigation(bool isMobile) {
    if (isMobile) {
      return TopBarMenuButton(
        onPressed: _openMobileMenu,
      );
    }

    return TopBarDesktopNavigation(
      activePage: widget.activePage,
      onNavigate: widget.onNavigate,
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
      isScrolled: widget.isScrolled,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: TopBar.height,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? AppSpacing.md : AppSpacing.xxl,
            ),
            child: Row(
              children: [
                _buildBrandLogo(),
                const Spacer(),
                _buildNavigation(isMobile),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
