import 'package:baqalaty/core/theme/app_colors.dart';
import 'package:baqalaty/core/theme/app_radius.dart';
import 'package:baqalaty/core/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

/// Builds the two themes from tokens only.
///
/// Component themes are configured here first; a custom widget wrapper is only
/// justified when a theme cannot express the state (for example `isLoading`).
abstract final class AppTheme {
  static ThemeData light() => _build(AppColors.light, Brightness.light);

  static ThemeData dark() => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors c, Brightness brightness) {
    // Arabic line height is used for both locales so switching language never
    // shifts the vertical rhythm; Latin text reads fine at 1.5.
    const isArabic = true;
    final text = AppTypography.textTheme(
      isArabic: isArabic,
      primary: c.textPrimary,
      secondary: c.textSecondary,
    );

    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.brand,
      onPrimary: c.onBrand,
      secondary: c.accent,
      onSecondary: c.onAccent,
      error: c.danger,
      onError: c.bg,
      surface: c.surface,
      onSurface: c.textPrimary,
      surfaceContainerHighest: c.surfaceAlt,
      onSurfaceVariant: c.textSecondary,
      outline: c.outline,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.bg,
      canvasColor: c.bg,
      fontFamily: AppTypography.fontFamily,
      fontFamilyFallback: AppTypography.fallback,
      textTheme: text,
      extensions: <ThemeExtension<dynamic>>[c],
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: c.bg,
        surfaceTintColor: Colors.transparent,
        foregroundColor: c.textPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleLarge,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.brand,
          foregroundColor: c.onBrand,
          disabledBackgroundColor: c.outline,
          disabledForegroundColor: c.textMuted,
          minimumSize: const Size(0, 52),
          textStyle: text.labelLarge,
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.allS),
          elevation: 0,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: c.brand,
          textStyle: text.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surfaceAlt,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: text.bodyMedium?.copyWith(color: c.textMuted),
        border: const OutlineInputBorder(
          borderRadius: AppRadius.allS,
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.allS,
          borderSide: BorderSide(color: c.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.allS,
          borderSide: BorderSide(color: c.brand, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.allS,
          borderSide: BorderSide(color: c.danger),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: c.surfaceAlt,
        contentTextStyle: text.bodyMedium,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.allS),
      ),
      dividerTheme: DividerThemeData(color: c.outline, thickness: 1, space: 1),
    );
  }
}
