import 'dart:io';

import 'package:baqalaty/core/l10n/l10n.dart';
import 'package:baqalaty/core/theme/app_theme.dart';
import 'package:baqalaty/dev/components_gallery.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// Visual guard for the shared components. Skipped by default like the shell
/// goldens: run with `flutter test --run-skipped` (and `--update-goldens` to
/// regenerate on this machine).
const bool _skip = true;

Future<void> _loadFonts() async {
  final fontLoader = FontLoader('IBMPlexSansArabic');
  for (final file in <String>[
    'assets/fonts/IBMPlexSansArabic-Regular.ttf',
    'assets/fonts/IBMPlexSansArabic-Medium.ttf',
    'assets/fonts/IBMPlexSansArabic-SemiBold.ttf',
  ]) {
    final bytes = File(file).readAsBytesSync();
    fontLoader.addFont(Future<ByteData>.syncValue(ByteData.view(bytes.buffer)));
  }
  await fontLoader.load();
}

Future<void> _pumpGallery(
  WidgetTester tester, {
  required bool dark,
  String language = 'ar',
}) async {
  tester.view.physicalSize = const Size(390, 1700);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      locale: Locale(language),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      home: const ComponentsGallery(),
    ),
  );
  // Two frames so the entry animations (which start in a post-frame callback)
  // actually run to completion before the screenshot.
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pump();
}

void main() {
  setUpAll(_loadFonts);

  testWidgets('components, light', skip: _skip, (tester) async {
    await _pumpGallery(tester, dark: false);
    await expectLater(
      find.byType(ComponentsGallery),
      matchesGoldenFile('components_light.png'),
    );
  });

  testWidgets('components, dark', skip: _skip, (tester) async {
    await _pumpGallery(tester, dark: true);
    await expectLater(
      find.byType(ComponentsGallery),
      matchesGoldenFile('components_dark.png'),
    );
  });

  // The same screen in English: proves the components follow the locale in
  // both directions, not just that they look right in Arabic.
  testWidgets('components, english', skip: _skip, (tester) async {
    await _pumpGallery(tester, dark: false, language: 'en');
    await expectLater(
      find.byType(ComponentsGallery),
      matchesGoldenFile('components_en.png'),
    );
  });
}
