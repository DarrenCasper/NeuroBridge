import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:neurobridge/core/router/routes.dart';
import 'package:neurobridge/core/theme/app_colors.dart';
import 'package:neurobridge/core/theme/app_spacing.dart';
import 'package:neurobridge/core/theme/app_typography.dart';

/// Hosts the four tab branches behind a notched bottom bar with a
/// center-docked FAB for Mode Tenang. Mode Tenang is deliberately not a
/// tab — it's the one thing a parent must reach in a single tap from
/// anywhere, mid-meltdown, one-handed.
class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      body: navigationShell,
      floatingActionButton: Semantics(
        button: true,
        label: 'Mode tenang',
        child: FloatingActionButton(
          onPressed: () => context.push(Routes.calm),
          backgroundColor: colors.iris,
          foregroundColor: colors.paper,
          child: const Icon(Icons.spa_rounded),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: AppSpacing.sm,
        color: colors.paper,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 72,
        child: Row(
          children: [
            _TabItem(
              icon: Icons.home_rounded,
              label: 'Beranda',
              selected: navigationShell.currentIndex == 0,
              onTap: () => _goBranch(0),
            ),
            _TabItem(
              icon: Icons.grid_view_rounded,
              label: 'Kartu Emosi',
              selected: navigationShell.currentIndex == 1,
              onTap: () => _goBranch(1),
            ),
            const SizedBox(width: 56),
            _TabItem(
              icon: Icons.menu_book_rounded,
              label: 'Jurnal',
              selected: navigationShell.currentIndex == 2,
              onTap: () => _goBranch(2),
            ),
            _TabItem(
              icon: Icons.insights_rounded,
              label: 'Perkembangan',
              selected: navigationShell.currentIndex == 3,
              onTap: () => _goBranch(3),
            ),
          ],
        ),
      ),
    );
  }

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = selected ? colors.iris : colors.slate;

    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 72,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  label,
                  style: context.type.caption.copyWith(
                    color: color,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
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
