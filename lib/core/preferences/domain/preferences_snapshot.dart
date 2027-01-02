// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:baqalaty/core/preferences/domain/app_language.dart';
import 'package:baqalaty/core/preferences/domain/app_theme_mode.dart';
import 'package:equatable/equatable.dart';

/// The two preferences that must be known before the first frame, so the app
/// never flashes the wrong theme or the wrong language.
class PreferencesSnapshot extends Equatable {
  const PreferencesSnapshot({
    this.themeMode = AppThemeMode.system,
    this.language = AppLanguage.ar,
  });

  final AppThemeMode themeMode;
  final AppLanguage language;

  PreferencesSnapshot copyWith({
    AppThemeMode? themeMode,
    AppLanguage? language,
  }) {
    return PreferencesSnapshot(
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
    );
  }

  @override
  List<Object?> get props => <Object?>[themeMode, language];
}
