import 'package:baqalaty/core/preferences/domain/preferences_snapshot.dart';

/// Reads and writes the appearance and language choices.
///
/// Saving is best-effort: a failed write means the choice is not remembered
/// next launch, which is not worth blocking the UI for.
abstract interface class PreferencesRepository {
  Future<PreferencesSnapshot> load();

  Future<void> saveThemeMode(String themeModeName);

  Future<void> saveLanguage(String languageCode);
}
