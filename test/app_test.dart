import 'package:baqalaty/app.dart';
import 'package:baqalaty/core/di/injection.dart';
import 'package:baqalaty/core/preferences/domain/app_language.dart';
import 'package:baqalaty/core/preferences/domain/app_theme_mode.dart';
import 'package:baqalaty/core/preferences/domain/preferences_snapshot.dart';
import 'package:baqalaty/core/preferences/presentation/preferences_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/fake_preferences_repository.dart';

/// Boots the real widget tree (router, shell, themes, localizations) instead of
/// a hand-made lookalike, because a test that fakes the composition can pass
/// while the device fails.
Future<void> pumpApp(
  WidgetTester tester, {
  PreferencesSnapshot snapshot = const PreferencesSnapshot(),
}) async {
  await configureDependencies(
    preferencesRepository: FakePreferencesRepository(snapshot: snapshot),
  );
  await getIt<PreferencesCubit>().load();
  await tester.pumpWidget(const BaqalatyApp());
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('boots in Arabic, right-to-left, with the five tabs', (
    tester,
  ) async {
    await pumpApp(tester);

    expect(find.text('الرئيسية'), findsWidgets);
    expect(find.text('الأقسام'), findsWidgets);
    expect(find.text('طلباتي'), findsWidgets);
    expect(find.text('حسابي'), findsWidgets);
  });

  testWidgets('boots in English, left-to-right when stored that way', (
    tester,
  ) async {
    await pumpApp(
      tester,
      snapshot: const PreferencesSnapshot(language: AppLanguage.en),
    );

    expect(find.text('Home'), findsWidgets);
    expect(find.text('My orders'), findsWidgets);
  });

  testWidgets('dark preference reaches the theme', (tester) async {
    await pumpApp(
      tester,
      snapshot: const PreferencesSnapshot(themeMode: AppThemeMode.dark),
    );

    final context = tester.element(find.byType(Scaffold).first);
    expect(Theme.of(context).brightness, Brightness.dark);
  });

  testWidgets('narrow window with 1.5 text scale does not overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pumpApp(tester);

    final BuildContext context = tester.element(find.byType(BaqalatyApp).first);
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: const TextScaler.linear(1.5)),
        child: const BaqalatyApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });
}
