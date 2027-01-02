import 'package:baqalaty/core/l10n/l10n.dart';
import 'package:baqalaty/core/theme/app_colors.dart';
import 'package:baqalaty/core/theme/app_spacing.dart';
import 'package:baqalaty/core/widgets/app_button.dart';
import 'package:baqalaty/core/widgets/preferences_toggles.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Temporary body for a tab whose feature lands in a later session.
///
/// It names the session that builds it, so nothing looks like a dead button or
/// a forgotten screen.
class PlaceholderPage extends StatelessWidget {
  // The shorthand this lint suggests reads as `new(...)` in the class body,
  // which is harder to follow than the explicit name.
  // ignore: unnecessary_type_name_in_constructor
  const PlaceholderPage({
    required this.title,
    required this.session,
    this.showPreferences = false,
    super.key,
  });

  final String title;
  final String session;

  /// The account tab hosts the appearance and language controls until the real
  /// settings screen lands in S10, so S1 is verifiable by eye.
  final bool showPreferences;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xxl,
            AppSpacing.xxl,
            AppSpacing.xxl,
            // Clears the floating nav bar (extendBody) so nothing sits under it.
            110,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            // Content follows the locale: start is the right edge in Arabic
            // and the left edge in English, never a fixed side.
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.start,
              ),
              const SizedBox(height: AppSpacing.s),
              Text(
                context.l10n.comingInSession(session),
                style: Theme.of(context).textTheme.bodyMedium
                    ?.copyWith(color: context.colors.textMuted),
                textAlign: TextAlign.start,
              ),
              if (showPreferences) ...<Widget>[
                const SizedBox(height: AppSpacing.xxxl),
                const PreferencesToggles(),
                // Debug only: a way into the component gallery without a run
                // flag. Release builds never show this.
                if (kDebugMode) ...<Widget>[
                  const SizedBox(height: AppSpacing.xl),
                  AppButton(
                    label: context.l10n.devComponents,
                    variant: AppButtonVariant.secondary,
                    icon: Icons.widgets_outlined,
                    expand: false,
                    onPressed: () => context.push('/dev/components'),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
