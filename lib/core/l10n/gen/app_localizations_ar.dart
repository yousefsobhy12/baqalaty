// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'بقالتي';

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabCategories => 'الأقسام';

  @override
  String get tabOffers => 'العروض';

  @override
  String get tabOrders => 'طلباتي';

  @override
  String get tabAccount => 'حسابي';

  @override
  String get retry => 'حاول تاني';

  @override
  String get errorTitle => 'في حاجة غلط';

  @override
  String get errorUnexpected => 'في حاجة غلط حصلت. حاول تاني.';

  @override
  String get errorNetwork => 'اتأكد من النت وحاول تاني.';

  @override
  String get errorConfiguration => 'التطبيق لسه مش متظبط. تقدر تتصفح كضيف.';

  @override
  String get pageNotFound => 'الصفحة دي مش موجودة';

  @override
  String comingInSession(String session) {
    return 'هيتعمل في جلسة $session';
  }

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get themeSystem => 'حسب النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'غامق';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get guest => 'ضيف';

  @override
  String get devComponents => 'مكوّنات التصميم (تجريبي)';
}
