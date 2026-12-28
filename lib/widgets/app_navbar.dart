import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/auth_provider.dart';
import '../routes.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'responsive.dart';

/// One navigation link.
class NavLink {
  final String label;
  final String route;
  const NavLink(this.label, this.route);
}

const List<NavLink> mainNavLinks = [
  NavLink('Reading', AppRoutes.reading),
  NavLink('Exercises', AppRoutes.relaxation),
  NavLink('Sounds', AppRoutes.sounds),
  NavLink('Journal', AppRoutes.journal),
  NavLink('Escape', AppRoutes.escape),
  NavLink('Sleep', AppRoutes.sleep),
  NavLink('Detox', AppRoutes.detox),
];

const List<NavLink> allNavLinks = [
  NavLink('Home', AppRoutes.home),
  NavLink('Peaceful Reading', AppRoutes.reading),
  NavLink('Relaxation Exercises', AppRoutes.relaxation),
  NavLink('Guided Breathing', AppRoutes.breathing),
  NavLink('Nature Sounds', AppRoutes.sounds),
  NavLink('My Quiet Journal', AppRoutes.journal),
  NavLink('Virtual Escape', AppRoutes.escape),
  NavLink('Daily Reflection', AppRoutes.reflection),
  NavLink('Sleep Corner', AppRoutes.sleep),
  NavLink('Digital Detox & Focus', AppRoutes.detox),
  NavLink('Favorites', AppRoutes.favorites),
  NavLink('Profile', AppRoutes.profile),
  NavLink('About Us', AppRoutes.about),
  NavLink('Contact Us', AppRoutes.contact),
];

/// Sticky top navigation bar (desktop links / mobile hamburger).
class AppNavbar extends StatelessWidget implements PreferredSizeWidget {
  final String currentRoute;
  final bool dark;

  const AppNavbar({super.key, required this.currentRoute, this.dark = false});

  @override
  Size get preferredSize => const Size.fromHeight(72);

  void _go(BuildContext context, String route) {
    if (route == currentRoute) return;
    Navigator.of(context).pushNamedAndRemoveUntil(route, (r) => false);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = Responsive.isDesktop(width);
    final bg = dark ? AppColors.nightBackground : AppColors.cream;
    final fg = dark ? AppColors.nightText : AppColors.deepGreen;

    return Material(
      color: bg.withValues(alpha: 0.96),
      child: Container(
        height: 72,
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.pagePadding(width),
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: dark
                  ? Colors.white.withValues(alpha: 0.08)
                  : AppColors.border,
            ),
          ),
        ),
        child: Row(
          children: [
            // Logo
            InkWell(
              onTap: () => _go(context, AppRoutes.home),
              borderRadius: BorderRadius.circular(12),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: AppColors.forest,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.spa_outlined,
                      color: AppColors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'StillSpace',
                        style: AppTheme.heading(22, color: fg),
                      ),
                      if (width > 560)
                        Text(
                          'A little space to breathe',
                          style: TextStyle(
                            fontSize: 11,
                            color: dark
                                ? AppColors.nightMuted
                                : AppColors.textMuted,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(),
            if (isDesktop) ...[
              for (final link in mainNavLinks)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: TextButton(
                    onPressed: () => _go(context, link.route),
                    style: TextButton.styleFrom(
                      foregroundColor: link.route == currentRoute
                          ? AppColors.forest
                          : fg,
                      textStyle: TextStyle(
                        fontSize: 15,
                        fontWeight: link.route == currentRoute
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                    ),
                    child: Text(link.label),
                  ),
                ),
              const SizedBox(width: 8),
              IconButton(
                tooltip: 'Favorites',
                onPressed: () => _go(context, AppRoutes.favorites),
                icon: Icon(Icons.favorite_border, color: fg),
              ),
              const SizedBox(width: 4),
              _AuthButton(dark: dark, onGo: _go),
            ] else ...[
              IconButton(
                tooltip: 'Favorites',
                onPressed: () => _go(context, AppRoutes.favorites),
                icon: Icon(Icons.favorite_border, color: fg),
              ),
              Builder(
                builder: (context) => IconButton(
                  tooltip: 'Menu',
                  onPressed: () => Scaffold.of(context).openEndDrawer(),
                  icon: Icon(Icons.menu, color: fg),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AuthButton extends StatelessWidget {
  final bool dark;
  final void Function(BuildContext, String) onGo;

  const _AuthButton({required this.dark, required this.onGo});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (auth.isSignedIn) {
      return OutlinedButton.icon(
        onPressed: () => onGo(context, AppRoutes.profile),
        icon: const Icon(Icons.person_outline, size: 18),
        label: Text(auth.user!.name.split(' ').first),
        style: OutlinedButton.styleFrom(
          foregroundColor: dark ? AppColors.nightText : AppColors.deepGreen,
          side: BorderSide(
            color: dark ? AppColors.nightMuted : AppColors.border,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        ),
      );
    }
    return ElevatedButton(
      onPressed: () => onGo(context, AppRoutes.login),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.forest,
        foregroundColor: AppColors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
      ),
      child: const Text('Log in'),
    );
  }
}

/// Mobile drawer with every screen link.
class AppDrawer extends StatelessWidget {
  final String currentRoute;
  final bool dark;

  const AppDrawer({super.key, required this.currentRoute, this.dark = false});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Drawer(
      backgroundColor: dark ? AppColors.nightBackground : AppColors.cream,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: AppColors.forest,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.spa_outlined,
                      color: AppColors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'StillSpace',
                    style: AppTheme.heading(
                      24,
                      color: dark ? AppColors.nightText : AppColors.deepGreen,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(),
            for (final link in allNavLinks)
              ListTile(
                title: Text(link.label),
                selected: link.route == currentRoute,
                selectedColor: AppColors.forest,
                onTap: () {
                  Navigator.of(context).pop();
                  if (link.route != currentRoute) {
                    Navigator.of(
                      context,
                    ).pushNamedAndRemoveUntil(link.route, (r) => false);
                  }
                },
              ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.login),
              title: Text(auth.isSignedIn ? 'My Profile' : 'Log in'),
              onTap: () {
                Navigator.of(context).pop();
                Navigator.of(context).pushNamedAndRemoveUntil(
                  auth.isSignedIn ? AppRoutes.profile : AppRoutes.login,
                  (r) => false,
                );
              },
            ),
            if (!auth.isSignedIn)
              ListTile(
                leading: const Icon(Icons.person_add_alt_outlined),
                title: const Text('Create account'),
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(
                    context,
                  ).pushNamedAndRemoveUntil(AppRoutes.signup, (r) => false);
                },
              ),
          ],
        ),
      ),
    );
  }
}
