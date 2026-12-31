import 'package:baqalaty/app.dart';
import 'package:baqalaty/core/di/injection.dart';
import 'package:baqalaty/core/preferences/presentation/preferences_cubit.dart';
import 'package:flutter/widgets.dart';

/// Only initialisation lives here: dependencies, then the stored preferences,
/// then the app. Everything else belongs to `app.dart` and below.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();
  await getIt<PreferencesCubit>().load();

  runApp(const BaqalatyApp());
}
