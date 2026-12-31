import 'package:baqalaty/core/l10n/gen/app_localizations.dart';
import 'package:flutter/widgets.dart';

export 'package:baqalaty/core/l10n/gen/app_localizations.dart';

/// `context.l10n.tabHome` instead of `AppLocalizations.of(context)!.tabHome`.
extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  bool get isArabic => Localizations.localeOf(this).languageCode == 'ar';

  bool get isRtl => Directionality.of(this) == TextDirection.rtl;
}
