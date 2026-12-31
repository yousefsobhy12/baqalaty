import 'package:baqalaty/core/preferences/data/preferences_data_source.dart';
import 'package:baqalaty/core/preferences/data/preferences_repository_impl.dart';
import 'package:baqalaty/core/preferences/domain/preferences_repository.dart';
import 'package:baqalaty/core/preferences/presentation/preferences_cubit.dart';
import 'package:get_it/get_it.dart';

void registerPreferences(GetIt getIt, {PreferencesRepository? repository}) {
  if (!getIt.isRegistered<PreferencesRepository>()) {
    getIt
      ..registerLazySingleton<PreferencesDataSource>(
        () => PreferencesDataSource(getIt()),
      )
      ..registerLazySingleton<PreferencesRepository>(
        () => repository ?? PreferencesRepositoryImpl(getIt()),
      );
  }
  getIt.registerLazySingleton<PreferencesCubit>(
    () => PreferencesCubit(getIt<PreferencesRepository>()),
  );
}
