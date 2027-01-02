// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:baqalaty/core/l10n/l10n.dart';
import 'package:baqalaty/core/widgets/app_nav_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Holds the five tabs with an indexed stack so each tab keeps its own
/// navigation state, and pops back to the first tab instead of exiting.
class ShellPage extends StatelessWidget {
  const ShellPage({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: AppNavBar(
        currentIndex: navigationShell.currentIndex,
        onSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        destinations: <AppNavDestination>[
          AppNavDestination(
            label: l10n.tabHome,
            icon: Icons.home_outlined,
            selectedIcon: Icons.home_rounded,
          ),
          AppNavDestination(
            label: l10n.tabCategories,
            icon: Icons.grid_view_outlined,
            selectedIcon: Icons.grid_view_rounded,
          ),
          AppNavDestination(
            label: l10n.tabOffers,
            icon: Icons.local_offer_outlined,
            selectedIcon: Icons.local_offer_rounded,
          ),
          AppNavDestination(
            label: l10n.tabOrders,
            icon: Icons.receipt_long_outlined,
            selectedIcon: Icons.receipt_long_rounded,
          ),
          AppNavDestination(
            label: l10n.tabAccount,
            icon: Icons.person_outline_rounded,
            selectedIcon: Icons.person_rounded,
          ),
        ],
      ),
    );
  }
}
