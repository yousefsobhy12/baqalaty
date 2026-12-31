import 'package:baqalaty/core/preferences/domain/preferences_repository.dart';
import 'package:baqalaty/core/preferences/domain/preferences_snapshot.dart';

/// Hand-written fake: faster and clearer than a mock for a two-field store.
class FakePreferencesRepository implements PreferencesRepository {
  new({PreferencesSnapshot? snapshot})
    : _snapshot = snapshot ?? const PreferencesSnapshot();

  PreferencesSnapshot _snapshot;
  String? lastSavedThemeMode;
  String? lastSavedLanguage;

  @override
  Future<PreferencesSnapshot> load() async => _snapshot;

  @override
  Future<void> saveThemeMode(String themeModeName) async {
    lastSavedThemeMode = themeModeName;
    _snapshot = _snapshot.copyWith();
  }

  @override
  Future<void> saveLanguage(String languageCode) async {
    lastSavedLanguage = languageCode;
  }
}
