// The shorthand this lint suggests renders as `new(...)` in the source, which
// hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:baqalaty/core/l10n/l10n.dart';
import 'package:baqalaty/core/theme/app_colors.dart';
import 'package:baqalaty/core/theme/app_spacing.dart';
import 'package:baqalaty/core/widgets/app_button.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';

/// The four states every data screen must handle, plus the switcher that picks
/// between them. An empty list is a state, never an error.
///
/// None of these fade in from zero opacity: content the user can miss is a bug,
/// so the motion budget is spent on the nav bar, cards and the snackbar.

/// Shimmering placeholder block used while content loads.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({this.height = 16, this.width, this.radius = 8, super.key});

  final double height;
  final double? width;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    final box = Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(radius),
      ),
    );

    if (reduceMotion) {
      return box;
    }
    return box
        .animate(onPlay: (controller) => controller.repeat())
        .shimmer(
          duration: const Duration(milliseconds: 1400),
          color: colors.surface.withValues(alpha: 0.55),
        );
  }
}

/// Empty state with a clear next action.
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    required this.title,
    this.message,
    this.icon = Icons.inventory_2_outlined,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final String? message;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return _StateScaffold(
      icon: icon,
      iconColor: context.colors.textMuted,
      title: title,
      message: message,
      actionLabel: actionLabel,
      onAction: onAction,
    );
  }
}

/// Error state that always offers a retry.
class ErrorStateView extends StatelessWidget {
  const ErrorStateView({
    required this.message,
    required this.onRetry,
    this.title,
    super.key,
  });

  final String? title;
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return _StateScaffold(
      icon: Icons.cloud_off_rounded,
      iconColor: context.colors.danger,
      title: title ?? context.l10n.errorTitle,
      message: message,
      actionLabel: context.l10n.retry,
      onAction: onRetry,
    );
  }
}

class _StateScaffold extends StatelessWidget {
  const _StateScaffold({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    // Center shrink-wraps to its child when height is unbounded (inside a
    // ListView) and fills and centres when it is bounded (a Scaffold body).
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.surfaceAlt,
                border: Border.all(color: colors.outline),
              ),
              child: Icon(icon, size: 28, color: iconColor),
            ),
            const SizedBox(height: AppSpacing.l),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (message != null) ...<Widget>[
              const SizedBox(height: AppSpacing.xs),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: colors.textMuted),
              ),
            ],
            if (actionLabel != null && onAction != null) ...<Widget>[
              const SizedBox(height: AppSpacing.xl),
              AppButton(
                label: actionLabel!,
                onPressed: onAction,
                expand: false,
                height: 46,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
