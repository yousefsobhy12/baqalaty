import 'package:material_ui/material_ui.dart';

/// Typography tokens.
///
/// One family (IBM Plex Sans Arabic) with a Latin fallback, and a taller line
/// height for Arabic so diacritics and descenders never clip.
abstract final class AppTypography {
  static const String fontFamily = 'IBMPlexSansArabic';
  static const List<String> fallback = <String>[
    'Roboto',
    'Noto Sans Arabic',
    'Segoe UI',
  ];

  static const double _arabicHeight = 1.5;
  static const double _latinHeight = 1.3;

  static TextTheme textTheme({
    required bool isArabic,
    required Color primary,
    required Color secondary,
  }) {
    final height = isArabic ? _arabicHeight : _latinHeight;
    TextStyle style(double size, FontWeight weight, Color color) {
      return TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fallback,
        fontSize: size,
        fontWeight: weight,
        height: height,
        color: color,
        letterSpacing: 0,
      );
    }

    return TextTheme(
      displaySmall: style(28, FontWeight.w600, primary),
      headlineMedium: style(24, FontWeight.w600, primary),
      headlineSmall: style(21, FontWeight.w600, primary),
      titleLarge: style(18, FontWeight.w600, primary),
      titleMedium: style(16, FontWeight.w600, primary),
      titleSmall: style(14, FontWeight.w600, primary),
      bodyLarge: style(15, FontWeight.w400, primary),
      bodyMedium: style(13.5, FontWeight.w400, primary),
      bodySmall: style(12, FontWeight.w400, secondary),
      labelLarge: style(14, FontWeight.w600, primary),
      labelMedium: style(12, FontWeight.w500, secondary),
      labelSmall: style(10.5, FontWeight.w500, secondary),
    );
  }
}
