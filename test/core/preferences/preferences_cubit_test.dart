import 'package:baqalaty/core/preferences/domain/app_language.dart';
import 'package:baqalaty/core/preferences/domain/app_theme_mode.dart';
import 'package:baqalaty/core/preferences/domain/preferences_snapshot.dart';
import 'package:baqalaty/core/preferences/presentation/preferences_cubit.dart';
import 'package:baqalaty/core/preferences/presentation/preferences_state.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_preferences_repository.dart';

void main() {
  late FakePreferencesRepository repository;

  setUp(() {
    repository = FakePreferencesRepository();
  });

  group('PreferencesCubit', () {
    test('starts unloaded with the product defaults', () async {
      final cubit = PreferencesCubit(repository);
      expect(cubit.state.isLoaded, isFalse);
      expect(cubit.state.language, AppLanguage.ar);
      expect(cubit.state.themeMode, AppThemeMode.system);
      await cubit.close();
    });

    blocTest<PreferencesCubit, PreferencesState>(
      'load reads the stored snapshot',
      build: () => PreferencesCubit(
        FakePreferencesRepository(
          snapshot: const PreferencesSnapshot(
            themeMode: AppThemeMode.dark,
            language: AppLanguage.en,
          ),
        ),
      ),
      act: (cubit) => cubit.load(),
      expect: () => <PreferencesState>[
        const PreferencesState(
          themeMode: AppThemeMode.dark,
          language: AppLanguage.en,
          isLoaded: true,
        ),
      ],
    );

    blocTest<PreferencesCubit, PreferencesState>(
      'setThemeMode emits first, then persists',
      build: () => PreferencesCubit(repository),
      act: (cubit) => cubit.setThemeMode(AppThemeMode.light),
      expect: () => <PreferencesState>[
        const PreferencesState(themeMode: AppThemeMode.light),
      ],
      verify: (_) => expect(repository.lastSavedThemeMode, 'light'),
    );

    blocTest<PreferencesCubit, PreferencesState>(
      'setLanguage emits first, then persists',
      build: () => PreferencesCubit(repository),
      act: (cubit) => cubit.setLanguage(AppLanguage.en),
      expect: () => <PreferencesState>[
        const PreferencesState(language: AppLanguage.en),
      ],
      verify: (_) => expect(repository.lastSavedLanguage, 'en'),
    );
  });
}
