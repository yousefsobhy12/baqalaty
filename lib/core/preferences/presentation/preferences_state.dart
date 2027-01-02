// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:baqalaty/core/preferences/domain/app_language.dart';
import 'package:baqalaty/core/preferences/domain/app_theme_mode.dart';
import 'package:baqalaty/core/preferences/domain/preferences_snapshot.dart';
import 'package:equatable/equatable.dart';

class PreferencesState extends Equatable {
  const PreferencesState({
    this.themeMode = AppThemeMode.system,
    this.language = AppLanguage.ar,
    this.isLoaded = false,
  });

  factory fromSnapshot(PreferencesSnapshot snapshot) {
    return PreferencesState(
      themeMode: snapshot.themeMode,
      language: snapshot.language,
      isLoaded: true,
    );
  }

  final AppThemeMode themeMode;
  final AppLanguage language;
  final bool isLoaded;

  PreferencesState copyWith({
    AppThemeMode? themeMode,
    AppLanguage? language,
    bool? isLoaded,
  }) {
    return PreferencesState(
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
      isLoaded: isLoaded ?? this.isLoaded,
    );
  }

  @override
  List<Object?> get props => <Object?>[themeMode, language, isLoaded];
}
