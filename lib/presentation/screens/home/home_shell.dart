import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/router/app_router.dart';
import '../../../data/repositories/mock_data.dart';
import '../../../core/localization/app_localizations.dart';

/// HomeShell — persistent shell with glass bottom nav bar and side drawer
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.child});

  final Widget child;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  static const _destinations = [
    _NavDestination(
      icon: Icons.pending_actions_outlined,
      selectedIcon: Icons.pending_actions_rounded,
      label: 'requests',
      route: Routes.requests,
    ),
    _NavDestination(
      icon: Icons.inventory_2_outlined,
      selectedIcon: Icons.inventory_2_rounded,
      label: 'activity',
      route: Routes.activity,
    ),
    _NavDestination(
      icon: Icons.barcode_reader,
      selectedIcon: Icons.barcode_reader,
      label: 'dispense',
      route: Routes.dispense,
    ),
    _NavDestination(
      icon: Icons.chat_outlined,
      selectedIcon: Icons.chat_rounded,
      label: 'chat',
      route: Routes.chat,
    ),
  ];

  void _onDestinationSelected(int index) {
    setState(() => _selectedIndex = index);
    context.go(_destinations[index].route);
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final currentIndex = _indexFromLocation(location);
    if (currentIndex != _selectedIndex) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _selectedIndex = currentIndex);
      });
    }

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Row(
        children: [
          // Side drawer for tablet/desktop
          if (MediaQuery.of(context).size.width >= 600) _buildSideNav(),
          Expanded(child: widget.child),
        ],
      ),
      bottomNavigationBar: MediaQuery.of(context).size.width < 600
          ? _buildBottomNav()
          : null,
    );
  }

  int _indexFromLocation(String location) {
    if (location.startsWith(Routes.activity)) return 1;
    if (location.startsWith(Routes.dispense)) return 2;
    if (location.startsWith(Routes.chat)) return 3;
    return 0;
  }

  Widget _buildBottomNav() {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.6),
            border: Border(
              top: BorderSide(color: Colors.white.withValues(alpha: 0.2), width: 1),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.onSurface.withValues(alpha: 0.04),
                blurRadius: 24,
                offset: const Offset(0, -8),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 64,
              child: Row(
                children: List.generate(_destinations.length, (i) {
                  final dest = _destinations[i];
                  final isSelected = _selectedIndex == i;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => _onDestinationSelected(i),
                      behavior: HitTestBehavior.opaque,
                      child: AnimatedScale(
                        scale: isSelected ? 1.1 : 1.0,
                        duration: AppDurations.normal,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              isSelected ? dest.selectedIcon : dest.icon,
                              color: isSelected ? AppColors.primary : AppColors.outline,
                              size: 24,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              context.tr(dest.label),
                              style: AppTypography.controlLabel.copyWith(
                                color: isSelected ? AppColors.primary : AppColors.outline,
                                fontSize: 9,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSideNav() {
    final pharmacist = MockData.currentPharmacist;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          width: 280,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.7),
            border: Border(
              right: BorderSide(color: Colors.white.withValues(alpha: 0.2), width: 1),
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                // Profile header
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.primaryFixed,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.person_rounded, color: AppColors.primary, size: 28),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.tr(pharmacist.pharmacistName),
                              style: AppTypography.textTheme.titleSmall?.copyWith(
                                color: AppColors.onSurface,
                              ),
                            ),
                            Text(
                              context.tr('lead_pharmacist'),
                              style: AppTypography.textTheme.bodySmall?.copyWith(
                                color: AppColors.secondary,
                              ),
                            ),
                            Text(
                              '${context.tr('shift')}: ${context.tr('day').toUpperCase()}',
                              style: AppTypography.controlLabel.copyWith(
                                color: AppColors.primary,
                                fontSize: 9,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const Divider(height: 1),

                // Nav items
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Column(
                      children: List.generate(_destinations.length, (i) {
                        final dest = _destinations[i];
                        final isSelected = _selectedIndex == i;
                        return _SideNavItem(
                          icon: isSelected ? dest.selectedIcon : dest.icon,
                          label: context.tr(dest.label),
                          isSelected: isSelected,
                          onTap: () => _onDestinationSelected(i),
                        );
                      }),
                    ),
                  ),
                ),

                // Logout
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: _SideNavItem(
                    icon: Icons.logout_rounded,
                    label: context.tr('logout'),
                    isSelected: false,
                    isDestructive: true,
                    onTap: () => context.go(Routes.login),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavDestination {
  const _NavDestination({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.route,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final String route;
}

class _SideNavItem extends StatelessWidget {
  const _SideNavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.isDestructive = false,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final color = isDestructive
        ? AppColors.error
        : isSelected
            ? AppColors.primary
            : AppColors.secondary;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppDurations.normal,
        margin: const EdgeInsets.only(bottom: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.10)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(width: 12),
            Text(
              label,
              style: AppTypography.textTheme.labelMedium?.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
