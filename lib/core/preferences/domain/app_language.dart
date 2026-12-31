import 'package:flutter/widgets.dart';

/// App languages. Arabic is the default for this product.
enum AppLanguage {
  ar('ar'),
  en('en');

  new(this.code);

  final String code;

  Locale get locale => Locale(code);

  static AppLanguage fromCode(String? code) {
    return AppLanguage.values.firstWhere(
      (language) => language.code == code,
      orElse: () => AppLanguage.ar,
    );
  }
}
