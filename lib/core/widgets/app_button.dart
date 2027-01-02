// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:baqalaty/core/theme/app_colors.dart';
import 'package:baqalaty/core/theme/app_motion.dart';
import 'package:baqalaty/core/theme/app_radius.dart';
import 'package:baqalaty/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Visual weight of a button.
enum AppButtonVariant {
  /// The one action a screen is for.
  primary,

  /// A quieter action next to the primary one.
  secondary,

  /// Text-only, for "skip" and similar.
  ghost,

  /// Destructive, outlined so it never looks like the safe choice.
  danger,
}

/// The app's button.
///
/// `FilledButtonThemeData` covers the resting states, so this wrapper exists
/// for the two things a theme cannot express: the `isLoading` state and the
/// variant differences.
class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.icon,
    this.expand = true,
    this.height = 52,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final IconData? icon;
  final bool expand;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isDisabled = onPressed == null || isLoading;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    late final Color background;
    late final Color foreground;
    Border? border;

    switch (variant) {
      case AppButtonVariant.primary:
        background = isDisabled ? colors.outline : colors.brand;
        foreground = isDisabled ? colors.textMuted : colors.onBrand;
      case AppButtonVariant.secondary:
        background = colors.surfaceAlt;
        foreground = colors.textPrimary;
        border = Border.all(color: colors.outline);
      case AppButtonVariant.ghost:
        background = Colors.transparent;
        foreground = colors.textSecondary;
      case AppButtonVariant.danger:
        background = Colors.transparent;
        foreground = colors.danger;
        border = Border.all(color: colors.danger.withValues(alpha: 0.6));
    }

    final Widget content = isLoading
        ? SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              valueColor: AlwaysStoppedAnimation<Color>(foreground),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (icon != null) ...<Widget>[
                Icon(icon, size: 18, color: foreground),
                const SizedBox(width: AppSpacing.s),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: foreground,
                  ),
                ),
              ),
            ],
          );

    return Semantics(
      button: true,
      enabled: !isDisabled,
      label: label,
      child: AnimatedOpacity(
        duration: reduceMotion ? AppMotion.none : AppMotion.fast,
        opacity: isDisabled ? 0.85 : 1,
        child: Material(
          color: background,
          borderRadius: AppRadius.allS,
          child: InkWell(
            onTap: isDisabled ? null : onPressed,
            borderRadius: AppRadius.allS,
            child: Container(
              height: height,
              width: expand ? double.infinity : null,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.l),
              decoration: BoxDecoration(
                borderRadius: AppRadius.allS,
                border: border,
              ),
              alignment: Alignment.center,
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}
