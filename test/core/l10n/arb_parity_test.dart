import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Every locale must carry exactly the same keys. A new key that lands in one
/// file only fails here, before it becomes a runtime `null` in the other
/// language.
void main() {
  Set<String> keysOf(String path) {
    final json =
        jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
    return json.keys.where((key) => !key.startsWith('@')).toSet();
  }

  test('Arabic and English ARB files carry the same keys', () {
    final en = keysOf('lib/core/l10n/arb/app_en.arb');
    final ar = keysOf('lib/core/l10n/arb/app_ar.arb');

    expect(en.difference(ar), isEmpty, reason: 'Keys missing from app_ar.arb');
    expect(ar.difference(en), isEmpty, reason: 'Keys missing from app_en.arb');
    expect(en, isNotEmpty);
  });

  test('no value is left empty in either locale', () {
    for (final path in <String>[
      'lib/core/l10n/arb/app_en.arb',
      'lib/core/l10n/arb/app_ar.arb',
    ]) {
      final json =
          jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
      for (final entry in json.entries) {
        if (!entry.key.startsWith('@')) {
          expect(
            (entry.value as String).trim(),
            isNotEmpty,
            reason: '$path: ${entry.key}',
          );
        }
      }
    }
  });
}
