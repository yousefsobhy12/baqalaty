// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:baqalaty/core/l10n/l10n.dart';
import 'package:baqalaty/core/theme/app_colors.dart';
import 'package:baqalaty/core/theme/app_spacing.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Shown for an unknown route instead of a blank screen.
class RouteErrorPage extends StatelessWidget {
  const RouteErrorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  Icons.explore_off_outlined,
                  size: 44,
                  color: context.colors.textMuted,
                ),
                const SizedBox(height: AppSpacing.m),
                Text(
                  context.l10n.pageNotFound,
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.l),
                FilledButton(
                  onPressed: () => context.go('/'),
                  child: Text(context.l10n.tabHome),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
