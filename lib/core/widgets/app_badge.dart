// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:baqalaty/core/theme/app_colors.dart';
import 'package:baqalaty/core/theme/app_radius.dart';
import 'package:material_ui/material_ui.dart';

/// What a badge is saying, which decides its colour.
enum AppBadgeTone { brand, accent, danger, neutral }

/// Small status label: "fresh today", "-14%", "in transit", "cancelled".
class AppBadge extends StatelessWidget {
  const AppBadge(
    this.label, {
    this.tone = AppBadgeTone.brand,
    this.icon,
    super.key,
  });

  final String label;
  final AppBadgeTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (Color background, Color foreground) = switch (tone) {
      AppBadgeTone.brand => (colors.brand, colors.onBrand),
      AppBadgeTone.accent => (colors.highlight, colors.onBrand),
      AppBadgeTone.danger => (
        colors.danger.withValues(alpha: 0.16),
        colors.danger,
      ),
      AppBadgeTone.neutral => (colors.surfaceAlt, colors.textSecondary),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.pill,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: 11, color: foreground),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}
