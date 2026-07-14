import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import 'package:smart_farming_dss/l10n/generated/app_localizations.dart';

/// Phase 16.1 — App shell that wraps the five primary sections (Today,
/// Plan, Farms, Knowledge, Insights) in a persistent NavigationBar.
///
/// Each tab corresponds to one [StatefulShellBranch] in the router so
/// switching tabs preserves the inner navigation stack and scroll
/// position. Re-tapping the active tab pops the branch to its root
/// (matching the platform convention on both iOS and Android).
///
/// Phase 18 — system back button: on a non-Today branch, the first back
/// press switches to Today instead of exiting; on Today, the first back
/// shows "press back again to exit" and the second within 2 seconds
/// pops the app.
class ScaffoldWithNav extends StatefulWidget {
  const ScaffoldWithNav({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  State<ScaffoldWithNav> createState() => _ScaffoldWithNavState();
}

class _ScaffoldWithNavState extends State<ScaffoldWithNav> {
  DateTime? _lastBackPress;
  static const _exitWindow = Duration(seconds: 2);

  Future<void> _handleBack(bool didPop, Object? result) async {
    if (didPop) return;
    final shell = widget.navigationShell;
    if (shell.currentIndex != 0) {
      shell.goBranch(0);
      _lastBackPress = null;
      return;
    }
    final now = DateTime.now();
    final last = _lastBackPress;
    if (last != null && now.difference(last) < _exitWindow) {
      await SystemNavigator.pop();
      return;
    }
    _lastBackPress = now;
    if (!mounted) return;
    final l10n = AppL10n.of(context);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.pressBackAgainToExit),
          duration: _exitWindow,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: _handleBack,
      child: Scaffold(
        body: widget.navigationShell,
        bottomNavigationBar: NavigationBar(
          key: const Key('app.bottomNav'),
          selectedIndex: widget.navigationShell.currentIndex,
          onDestinationSelected: (i) => widget.navigationShell.goBranch(
            i,
            // Re-tapping the active tab pops to its branch root.
            initialLocation: i == widget.navigationShell.currentIndex,
          ),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.today_outlined),
              selectedIcon: const Icon(Icons.today),
              label: l10n.today,
            ),
            NavigationDestination(
              icon: const Icon(Icons.eco_outlined),
              selectedIcon: const Icon(Icons.eco),
              label: l10n.plan,
            ),
            NavigationDestination(
              icon: const Icon(Icons.agriculture_outlined),
              selectedIcon: const Icon(Icons.agriculture),
              label: l10n.farms,
            ),
            NavigationDestination(
              icon: const Icon(Icons.menu_book_outlined),
              selectedIcon: const Icon(Icons.menu_book),
              label: l10n.knowledge,
            ),
            NavigationDestination(
              icon: const Icon(Icons.insights_outlined),
              selectedIcon: const Icon(Icons.insights),
              label: l10n.insights,
            ),
          ],
        ),
      ),
    );
  }
}
