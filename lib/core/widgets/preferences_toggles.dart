// The shorthand this lint suggests renders as `new(...)` in the source,
// which hides which widget a call site builds. Keep the explicit names.
// ignore_for_file: unnecessary_type_name_in_constructor

import 'package:baqalaty/core/l10n/l10n.dart';
import 'package:baqalaty/core/preferences/domain/app_language.dart';
import 'package:baqalaty/core/preferences/domain/app_theme_mode.dart';
import 'package:baqalaty/core/preferences/presentation/preferences_cubit.dart';
import 'package:baqalaty/core/theme/app_colors.dart';
import 'package:baqalaty/core/theme/app_radius.dart';
import 'package:baqalaty/core/theme/app_spacing.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Appearance and language controls.
///
/// Temporary home: they live on the account tab until the real settings screen
/// lands in S10, but they are wired to the real cubit so switching is a
/// genuine product behaviour, not a mock.
class PreferencesToggles extends StatelessWidget {
  const PreferencesToggles({super.key});

  @override
  Widget build(BuildContext context) {
    final preferences = context.watch<PreferencesCubit>().state;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(l10n.settingsTheme, style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: AppSpacing.s),
        Wrap(
          spacing: AppSpacing.s,
          runSpacing: AppSpacing.s,
          children: <Widget>[
            for (final mode in AppThemeMode.values)
              _Choice(
                label: switch (mode) {
                  AppThemeMode.system => l10n.themeSystem,
                  AppThemeMode.light => l10n.themeLight,
                  AppThemeMode.dark => l10n.themeDark,
                },
                selected: preferences.themeMode == mode,
                onTap: () =>
                    context.read<PreferencesCubit>().setThemeMode(mode),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.l),
        Text(
          l10n.settingsLanguage,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: AppSpacing.s),
        Wrap(
          spacing: AppSpacing.s,
          runSpacing: AppSpacing.s,
          children: <Widget>[
            for (final language in AppLanguage.values)
              _Choice(
                label: switch (language) {
                  AppLanguage.ar => l10n.languageArabic,
                  AppLanguage.en => l10n.languageEnglish,
                },
                selected: preferences.language == language,
                onTap: () =>
                    context.read<PreferencesCubit>().setLanguage(language),
              ),
          ],
        ),
      ],
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.pill,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            color: selected ? colors.brand : colors.surfaceAlt,
            borderRadius: AppRadius.pill,
            border: Border.all(color: selected ? colors.brand : colors.outline),
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: selected ? colors.onBrand : colors.textSecondary,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
