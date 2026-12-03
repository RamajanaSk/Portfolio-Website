import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:ramajana05/core/controller/home_scroll_controller.dart';
import 'package:ramajana05/core/widgets/bars/topbar/top_bar.dart';
import 'package:ramajana05/core/widgets/bars/topbar/models/top_bar_page.dart';

class MainLayoutShell extends StatefulWidget {
  final Widget child;

  const MainLayoutShell({
    super.key,
    required this.child,
  });

  @override
  State<MainLayoutShell> createState() => _MainLayoutShellState();
}

class _MainLayoutShellState extends State<MainLayoutShell> {
  static const double _scrollThreshold = 70;

  bool _isScrolled = false;
  String? _currentPath;

  // ================================================
  // ACTIVE PAGE
  // ================================================

  TopBarPage? _getActivePage(String path) {
    if (path == '/') {
      return TopBarPage.home;
    }

    if (path == '/projects' || path.startsWith('/projects/')) {
      return TopBarPage.projects;
    }

    if (path == '/contact' || path.startsWith('/contact/')) {
      return TopBarPage.contact;
    }

    return null;
  }

  // ================================================
  // ROUTE DETECTION
  // ================================================

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final path = GoRouterState.of(context).uri.path;

    if (_currentPath != path) {
      _currentPath = path;
      _isScrolled = false;
    }
  }

  // ================================================
  // SCROLL DETECTION
  // ================================================

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification.depth != 0 || notification.metrics.axis != Axis.vertical) {
      return false;
    }

    final shouldCollapse = notification.metrics.pixels > _scrollThreshold;

    if (_isScrolled != shouldCollapse) {
      setState(() {
        _isScrolled = shouldCollapse;
      });
    }

    return false;
  }

  // ================================================
  // BUILD
  // ================================================

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final activePage = _getActivePage(path);

    return Scaffold(
      appBar: TopBar(
        title: 'RAMAJANA SKOPLJAK',
        isEnglish: true,
        isDropdownVisible: false,
        activePage: activePage,
        isScrolled: _isScrolled,
        onHomePressed: () {
          if (path == '/') {
            HomeScrollController.scrollToTop();
          } else {
            context.go('/');
          }
        },
        onProjectPressed: () {
          context.go('/projects');
        },
        onContactPressed: () {
          context.go('/contact');
        },
      ),
      body: NotificationListener<ScrollNotification>(
        onNotification: _onScrollNotification,
        child: widget.child,
      ),
    );
  }
}
