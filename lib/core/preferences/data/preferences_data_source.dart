import 'package:shared_preferences/shared_preferences.dart';

/// Thin wrapper around [SharedPreferences] so the repository can be tested
/// with a fake instead of a platform channel.
class PreferencesDataSource {
  new(this._prefs);

  static const String themeModeKey = 'preferences.theme_mode';
  static const String languageKey = 'preferences.language';

  final SharedPreferences _prefs;

  String? readThemeMode() => _prefs.getString(themeModeKey);

  String? readLanguage() => _prefs.getString(languageKey);

  Future<bool> writeThemeMode(String value) =>
      _prefs.setString(themeModeKey, value);

  Future<bool> writeLanguage(String value) =>
      _prefs.setString(languageKey, value);
}
