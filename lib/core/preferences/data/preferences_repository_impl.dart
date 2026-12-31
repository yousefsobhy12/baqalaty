import 'package:baqalaty/core/preferences/data/preferences_data_source.dart';
import 'package:baqalaty/core/preferences/domain/app_language.dart';
import 'package:baqalaty/core/preferences/domain/app_theme_mode.dart';
import 'package:baqalaty/core/preferences/domain/preferences_repository.dart';
import 'package:baqalaty/core/preferences/domain/preferences_snapshot.dart';

class PreferencesRepositoryImpl implements PreferencesRepository {
  const new(this._dataSource);

  final PreferencesDataSource _dataSource;

  @override
  Future<PreferencesSnapshot> load() async {
    return PreferencesSnapshot(
      themeMode: AppThemeMode.fromName(_dataSource.readThemeMode()),
      language: AppLanguage.fromCode(_dataSource.readLanguage()),
    );
  }

  @override
  Future<void> saveThemeMode(String themeModeName) =>
      _dataSource.writeThemeMode(themeModeName);

  @override
  Future<void> saveLanguage(String languageCode) =>
      _dataSource.writeLanguage(languageCode);
}
