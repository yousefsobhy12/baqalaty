// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:material_ui/material_ui.dart';

/// Semantic colour tokens for Baqalaty.
///
/// Every colour in the app must come from here through `context.colors`.
/// A hard-coded `Color(0x...)` outside this file is a bug: changing the
/// identity must be a one-file change.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.brand,
    required this.brandDeep,
    required this.brandMid,
    required this.onBrand,
    required this.accent,
    required this.onAccent,
    required this.highlight,
    required this.bg,
    required this.surface,
    required this.surfaceAlt,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.outline,
    required this.danger,
    required this.success,
    required this.glassFill,
    required this.glassBorder,
  });

  /// Dark identity: the one approved in the design file.
  static const AppColors dark = AppColors(
    brand: Color(0xFFABE063),
    brandDeep: Color(0xFF0F3A2C),
    brandMid: Color(0xFF1E9463),
    onBrand: Color(0xFF0B241C),
    accent: Color(0xFFABE063),
    onAccent: Color(0xFF0B241C),
    highlight: Color(0xFFF2A33C),
    bg: Color(0xFF061511),
    surface: Color(0xFF0B241C),
    surfaceAlt: Color(0xFF103024),
    textPrimary: Color(0xFFEAF3ED),
    textSecondary: Color(0xFFA9C2B6),
    textMuted: Color(0xFF7E9689),
    outline: Color(0xFF3A5A4C),
    danger: Color(0xFFFF9B8A),
    success: Color(0xFF7BD88F),
    glassFill: Color(0x1DFFFFFF),
    glassBorder: Color(0x21FFFFFF),
  );

  /// Light identity: same brand green, warm broken background, no pure white
  /// or pure black text.
  static const AppColors light = AppColors(
    brand: Color(0xFF177A4E),
    brandDeep: Color(0xFF0F3A2C),
    brandMid: Color(0xFF1E9463),
    onBrand: Color(0xFFFFFFFF),
    accent: Color(0xFFABE063),
    onAccent: Color(0xFF0B241C),
    highlight: Color(0xFFC97716),
    bg: Color(0xFFF7F4EC),
    surface: Color(0xFFFFFFFF),
    surfaceAlt: Color(0xFFEFEDE3),
    textPrimary: Color(0xFF0F2A20),
    textSecondary: Color(0xFF3F5A4E),
    textMuted: Color(0xFF5E7268),
    outline: Color(0xFFC9D6CE),
    danger: Color(0xFFB3261E),
    success: Color(0xFF1F7A3F),
    glassFill: Color(0x14FFFFFF),
    glassBorder: Color(0x1F000000),
  );

  final Color brand;
  final Color brandDeep;
  final Color brandMid;
  final Color onBrand;
  final Color accent;
  final Color onAccent;
  final Color highlight;
  final Color bg;
  final Color surface;
  final Color surfaceAlt;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color outline;
  final Color danger;
  final Color success;
  final Color glassFill;
  final Color glassBorder;

  @override
  AppColors copyWith({
    Color? brand,
    Color? brandDeep,
    Color? brandMid,
    Color? onBrand,
    Color? accent,
    Color? onAccent,
    Color? highlight,
    Color? bg,
    Color? surface,
    Color? surfaceAlt,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? outline,
    Color? danger,
    Color? success,
    Color? glassFill,
    Color? glassBorder,
  }) {
    return AppColors(
      brand: brand ?? this.brand,
      brandDeep: brandDeep ?? this.brandDeep,
      brandMid: brandMid ?? this.brandMid,
      onBrand: onBrand ?? this.onBrand,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      highlight: highlight ?? this.highlight,
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      outline: outline ?? this.outline,
      danger: danger ?? this.danger,
      success: success ?? this.success,
      glassFill: glassFill ?? this.glassFill,
      glassBorder: glassBorder ?? this.glassBorder,
    );
  }

  @override
  AppColors lerp(covariant AppColors? other, double t) {
    if (other == null) {
      return this;
    }
    return AppColors(
      brand: Color.lerp(brand, other.brand, t)!,
      brandDeep: Color.lerp(brandDeep, other.brandDeep, t)!,
      brandMid: Color.lerp(brandMid, other.brandMid, t)!,
      onBrand: Color.lerp(onBrand, other.onBrand, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      highlight: Color.lerp(highlight, other.highlight, t)!,
      bg: Color.lerp(bg, other.bg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      success: Color.lerp(success, other.success, t)!,
      glassFill: Color.lerp(glassFill, other.glassFill, t)!,
      glassBorder: Color.lerp(glassBorder, other.glassBorder, t)!,
    );
  }
}

/// Shortcut so features read `context.colors.brand` instead of digging into
/// `Theme.of(context).extension<AppColors>()!`.
extension AppColorsX on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
