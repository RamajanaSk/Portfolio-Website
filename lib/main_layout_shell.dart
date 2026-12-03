import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:ramajana05/core/controller/home_scroll_controller.dart';
import 'package:ramajana05/core/navigation/navigation_item.dart';
import 'package:ramajana05/core/widgets/bars/topbar/top_bar.dart';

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
  // NAVIGATION
  // ================================================

  void _navigateTo(NavigationItem item) {
    final currentPath = GoRouterState.of(context).uri.path;

    if (currentPath == item.route) {
      if (item == NavigationItem.home) {
        HomeScrollController.scrollToTop();
      }

      return;
    }

    context.go(item.route);
  }

  // ================================================
  // SCROLL DETECTION
  // ================================================

  bool _onScrollNotification(
    ScrollNotification notification,
  ) {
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
    final activePage = NavigationItem.fromPath(path);

    return Scaffold(
      appBar: TopBar(
        activePage: activePage,
        isScrolled: _isScrolled,
        onNavigate: _navigateTo,
      ),
      body: NotificationListener<ScrollNotification>(
        onNotification: _onScrollNotification,
        child: widget.child,
      ),
    );
  }
}
