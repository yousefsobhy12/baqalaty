import 'package:baqalaty/core/l10n/l10n.dart';
import 'package:baqalaty/core/router/app_routes.dart';
import 'package:baqalaty/core/router/route_error_page.dart';
import 'package:baqalaty/core/router/shell_page.dart';
import 'package:baqalaty/core/widgets/placeholder_page.dart';
import 'package:go_router/go_router.dart';

/// The single router for the app.
///
/// Tabs live in one [StatefulShellRoute] so each keeps its own stack; every
/// screen is added under the branch it belongs to in its own session.
GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: AppRoutes.home,
    errorBuilder: (context, state) => const RouteErrorPage(),
    routes: <RouteBase>[
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            ShellPage(navigationShell: navigationShell),
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) =>
                    PlaceholderPage(title: context.l10n.tabHome, session: 'S6'),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.categories,
                builder: (context, state) => PlaceholderPage(
                  title: context.l10n.tabCategories,
                  session: 'S6',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.offers,
                builder: (context, state) => PlaceholderPage(
                  title: context.l10n.tabOffers,
                  session: 'S10',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.orders,
                builder: (context, state) => PlaceholderPage(
                  title: context.l10n.tabOrders,
                  session: 'S9',
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: AppRoutes.account,
                builder: (context, state) => PlaceholderPage(
                  title: context.l10n.tabAccount,
                  session: 'S10',
                  showPreferences: true,
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
