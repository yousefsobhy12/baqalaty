import 'package:baqalaty/core/preferences/domain/preferences_repository.dart';
import 'package:baqalaty/core/preferences/preferences_injection.dart';
import 'package:baqalaty/core/router/app_router.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The app's service locator. Manual registration on purpose: it is easier to
/// read and explain than code generation, and there are few services.
final GetIt getIt = GetIt.instance;

/// Wires everything the app needs before the first frame.
///
/// The optional parameters exist so tests can pass fakes and run the real app
/// widget tree instead of a hand-made lookalike.
Future<void> configureDependencies({
  SharedPreferences? sharedPreferences,
  PreferencesRepository? preferencesRepository,
  GoRouter? router,
}) async {
  await getIt.reset();

  // Only touch the plugin when the real repository needs it: a test that
  // passes a fake repository must not reach a platform channel.
  final prefs =
      sharedPreferences ??
      (preferencesRepository == null
          ? await SharedPreferences.getInstance()
          : null);
  if (prefs != null) {
    getIt.registerSingleton<SharedPreferences>(prefs);
  }

  registerPreferences(getIt, repository: preferencesRepository);
  getIt.registerLazySingleton<GoRouter>(() => router ?? createAppRouter());
}
