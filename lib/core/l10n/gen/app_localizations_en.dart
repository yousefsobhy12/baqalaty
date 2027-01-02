// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Baqalaty';

  @override
  String get tabHome => 'Home';

  @override
  String get tabCategories => 'Categories';

  @override
  String get tabOffers => 'Offers';

  @override
  String get tabOrders => 'My orders';

  @override
  String get tabAccount => 'Account';

  @override
  String get retry => 'Try again';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get errorUnexpected => 'Something went wrong. Please try again.';

  @override
  String get errorNetwork => 'Check your connection and try again.';

  @override
  String get errorConfiguration =>
      'The app is not configured yet. You can still browse as a guest.';

  @override
  String get pageNotFound => 'This page does not exist';

  @override
  String comingInSession(String session) {
    return 'Coming in session $session';
  }

  @override
  String get settingsTheme => 'Appearance';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get guest => 'Guest';

  @override
  String get devComponents => 'Components (dev)';
}
