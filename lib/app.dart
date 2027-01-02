// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:baqalaty/core/di/injection.dart';
import 'package:baqalaty/core/l10n/l10n.dart';
import 'package:baqalaty/core/preferences/domain/app_theme_mode.dart';
import 'package:baqalaty/core/preferences/presentation/preferences_cubit.dart';
import 'package:baqalaty/core/preferences/presentation/preferences_state.dart';
import 'package:baqalaty/core/theme/app_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Root widget: wires theme, locale and router from [PreferencesCubit].
///
/// Preferences are already loaded in `main`, so the first frame is drawn with
/// the right theme and language and nothing flashes.
class BaqalatyApp extends StatelessWidget {
  const BaqalatyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PreferencesCubit>.value(
      value: getIt<PreferencesCubit>(),
      child: BlocBuilder<PreferencesCubit, PreferencesState>(
        builder: (context, preferences) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (context) => context.l10n.appName,
            routerConfig: getIt<GoRouter>(),
            locale: preferences.language.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: _themeMode(preferences.themeMode),
          );
        },
      ),
    );
  }

  ThemeMode _themeMode(AppThemeMode mode) {
    return switch (mode) {
      AppThemeMode.system => ThemeMode.system,
      AppThemeMode.light => ThemeMode.light,
      AppThemeMode.dark => ThemeMode.dark,
    };
  }
}
