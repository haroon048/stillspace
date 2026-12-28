import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import 'app_footer.dart';
import 'app_navbar.dart';
import 'responsive.dart';

/// Shared page frame: navbar + scrolling content + footer.
/// Every screen uses this so navigation stays consistent.
class PageShell extends StatelessWidget {
  final String currentRoute;
  final List<Widget> children;
  final bool dark;
  final bool showFooter;

  const PageShell({
    super.key,
    required this.currentRoute,
    required this.children,
    this.dark = false,
    this.showFooter = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: dark ? AppColors.nightBackground : AppColors.cream,
      appBar: AppNavbar(currentRoute: currentRoute, dark: dark),
      endDrawer: AppDrawer(currentRoute: currentRoute, dark: dark),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [...children, if (showFooter) const AppFooter()],
        ),
      ),
    );
  }
}

/// Centred content column with max width + page padding.
class PageContainer extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  final double topPadding;
  final double bottomPadding;

  const PageContainer({
    super.key,
    required this.child,
    this.maxWidth = 1180,
    this.topPadding = 48,
    this.bottomPadding = 72,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            Responsive.pagePadding(width),
            topPadding,
            Responsive.pagePadding(width),
            bottomPadding,
          ),
          child: child,
        ),
      ),
    );
  }
}
