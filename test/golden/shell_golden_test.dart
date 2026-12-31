import 'dart:io';

import 'package:baqalaty/app.dart';
import 'package:baqalaty/core/di/injection.dart';
import 'package:baqalaty/core/preferences/domain/app_language.dart';
import 'package:baqalaty/core/preferences/domain/app_theme_mode.dart';
import 'package:baqalaty/core/preferences/domain/preferences_snapshot.dart';
import 'package:baqalaty/core/preferences/presentation/preferences_cubit.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/fake_preferences_repository.dart';

/// Goldens are generated on the developer's machine and compared on others, so
/// a few hundred anti-aliased pixels will always differ between Linux and
/// Windows font rasterisation. A 2% budget ignores that noise while a real
/// layout regression (a bar covering the page) lands far above it.
class TolerantGoldenFileComparator extends LocalFileComparator {
  // The shorthand this lint suggests reads as `new(...)`, which hides which
  // comparator the goldens are compared with.
  // ignore: unnecessary_type_name_in_constructor
  TolerantGoldenFileComparator(super.testFile, {this.tolerance = 0.02});

  final double tolerance;

  @override
  Future<bool> compare(Uint8List imageBytes, Uri golden) async {
    final result = await GoldenFileComparator.compareLists(
      imageBytes,
      await getGoldenBytes(golden),
    );
    if (result.passed || result.diffPercent <= tolerance) {
      result.dispose();
      return true;
    }
    final error = await generateFailureOutput(result, golden, basedir);
    result.dispose();
    throw FlutterError(error);
  }
}

/// Visual guards for the shell.
///
/// These exist because green widget tests said "the tab bar is there" while the
/// bar was actually drawn over the whole screen: presence is not layout. Run
/// with `--update-goldens` after an intentional design change, and read the
/// images before merging.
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

Future<void> _pump(
  WidgetTester tester, {
  PreferencesSnapshot snapshot = const PreferencesSnapshot(),
  Size size = const Size(390, 844),
  double textScale = 1,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await configureDependencies(
    preferencesRepository: FakePreferencesRepository(snapshot: snapshot),
  );
  await getIt<PreferencesCubit>().load();
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(
        size: size,
        textScaler: TextScaler.linear(textScale),
      ),
      child: const BaqalatyApp(),
    ),
  );
  await tester.pumpAndSettle();
}

/// Goldens are a developer tool, not part of the default suite: pixel output
/// depends on the machine's font rasteriser, so they run on demand with
/// `flutter test --run-skipped` (and `--update-goldens` to regenerate).
const bool _skip = true;

void main() {
  setUpAll(() async {
    goldenFileComparator = TolerantGoldenFileComparator(
      Uri.parse('test/golden/shell_golden_test.dart'),
    );
    await _loadFonts();
  });

  testWidgets('home, light, arabic', skip: _skip, (tester) async {
    await _pump(tester);
    await expectLater(
      find.byType(BaqalatyApp),
      matchesGoldenFile('shell_home_light_ar.png'),
    );
  });

  testWidgets('home, dark, arabic', skip: _skip, (tester) async {
    await _pump(
      tester,
      snapshot: const PreferencesSnapshot(themeMode: AppThemeMode.dark),
    );
    await expectLater(
      find.byType(BaqalatyApp),
      matchesGoldenFile('shell_home_dark_ar.png'),
    );
  });

  testWidgets('account tab with the preference controls', skip: _skip, (
    tester,
  ) async {
    await _pump(tester);
    await tester.tap(find.byIcon(Icons.person_outline_rounded));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(BaqalatyApp),
      matchesGoldenFile('shell_account_light_ar.png'),
    );
  });

  testWidgets('narrow screen, english, 1.5 text scale', skip: _skip, (
    tester,
  ) async {
    await _pump(
      tester,
      snapshot: const PreferencesSnapshot(language: AppLanguage.en),
      size: const Size(360, 640),
      textScale: 1.5,
    );
    await expectLater(
      find.byType(BaqalatyApp),
      matchesGoldenFile('shell_home_light_en_360_x15.png'),
    );
  });
}
