import 'package:baqalaty/core/l10n/l10n.dart';
import 'package:baqalaty/core/router/app_routes.dart';
import 'package:baqalaty/core/router/route_error_page.dart';
import 'package:baqalaty/core/router/shell_page.dart';
import 'package:baqalaty/core/widgets/placeholder_page.dart';
import 'package:baqalaty/dev/components_gallery.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:go_router/go_router.dart';

/// The single router for the app.
///
/// Tabs live in one [StatefulShellRoute] so each keeps its own stack; every
/// screen is added under the branch it belongs to in its own session.
GoRouter createAppRouter() {
  return GoRouter(
    // Dev escape hatch: `flutter run --dart-define=START_ROUTE=/dev/components`
    // boots straight into a screen without touching this file. Release builds
    // have no value, so they always start at home.
    initialLocation: const String.fromEnvironment(
      'START_ROUTE',
      defaultValue: AppRoutes.home,
    ),
    errorBuilder: (context, state) => const RouteErrorPage(),
    routes: <RouteBase>[
      // Debug-only: the component gallery is never part of a release build.
      if (kDebugMode)
        GoRoute(
          path: '/dev/components',
          builder: (context, state) => const ComponentsGallery(),
        ),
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
