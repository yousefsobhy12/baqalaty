import 'package:baqalaty/core/preferences/domain/app_language.dart';
import 'package:baqalaty/core/preferences/domain/app_theme_mode.dart';
import 'package:baqalaty/core/preferences/domain/preferences_repository.dart';
import 'package:baqalaty/core/preferences/presentation/preferences_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Owns the two app-wide choices. Loaded before the first frame so the app
/// opens on the right theme and language without a flash.
class PreferencesCubit extends Cubit<PreferencesState> {
  new(this._repository) : super(const PreferencesState());

  final PreferencesRepository _repository;

  Future<void> load() async {
    final snapshot = await _repository.load();
    emit(PreferencesState.fromSnapshot(snapshot));
  }

  Future<void> setThemeMode(AppThemeMode mode) async {
    emit(state.copyWith(themeMode: mode));
    try {
      await _repository.saveThemeMode(mode.name);
    } on Object {
      // Non-critical: the UI already changed, the choice just will not be
      // remembered next launch.
    }
  }

  Future<void> setLanguage(AppLanguage language) async {
    emit(state.copyWith(language: language));
    try {
      await _repository.saveLanguage(language.code);
    } on Object {
      // Non-critical, same as above.
    }
  }
}
