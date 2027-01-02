import 'package:baqalaty/core/l10n/l10n.dart';
import 'package:baqalaty/core/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Pumps a widget inside the real app theme and localizations.
///
/// Components read `context.colors`, so a bare `MaterialApp` has no colour
/// tokens and every component throws: the test has to use the same theme the
/// app uses.
Future<void> pumpWithTheme(
  WidgetTester tester,
  Widget child, {
  bool dark = false,
  Locale locale = const Locale('ar'),
}) async {
  await tester.pumpWidget(
    MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(body: child),
    ),
  );
}
