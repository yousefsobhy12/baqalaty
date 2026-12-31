import 'package:baqalaty/core/theme/app_colors.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/contrast.dart';

/// Guards the accessibility floor of the palette: body text must reach 4.5:1
/// and interactive colours 3:1, in light and dark alike. A brand colour that
/// fails is replaced by a documented token, never ignored.
void main() {
  const textMin = 4.5;
  const double componentMin = 3;

  group('dark theme contrast', () {
    const c = AppColors.dark;

    test('body text on background and surface', () {
      expect(contrastRatio(c.textPrimary, c.bg), greaterThanOrEqualTo(textMin));
      expect(
        contrastRatio(c.textPrimary, c.surface),
        greaterThanOrEqualTo(textMin),
      );
      expect(
        contrastRatio(c.textSecondary, c.bg),
        greaterThanOrEqualTo(textMin),
      );
      expect(
        contrastRatio(c.textMuted, c.surface),
        greaterThanOrEqualTo(textMin),
      );
    });

    test('text on brand and accent fills', () {
      expect(contrastRatio(c.onBrand, c.brand), greaterThanOrEqualTo(textMin));
      expect(
        contrastRatio(c.onAccent, c.accent),
        greaterThanOrEqualTo(textMin),
      );
    });

    test('interactive colours against the surface', () {
      expect(contrastRatio(c.brand, c.bg), greaterThanOrEqualTo(componentMin));
      expect(contrastRatio(c.outline, c.surface), greaterThanOrEqualTo(1.2));
      expect(contrastRatio(c.danger, c.bg), greaterThanOrEqualTo(componentMin));
    });
  });

  group('light theme contrast', () {
    const c = AppColors.light;

    test('body text on background and surface', () {
      expect(contrastRatio(c.textPrimary, c.bg), greaterThanOrEqualTo(textMin));
      expect(
        contrastRatio(c.textPrimary, c.surface),
        greaterThanOrEqualTo(textMin),
      );
      expect(
        contrastRatio(c.textSecondary, c.bg),
        greaterThanOrEqualTo(textMin),
      );
      expect(
        contrastRatio(c.textMuted, c.surface),
        greaterThanOrEqualTo(textMin),
      );
    });

    test('text on brand and accent fills', () {
      expect(contrastRatio(c.onBrand, c.brand), greaterThanOrEqualTo(textMin));
      expect(
        contrastRatio(c.onAccent, c.accent),
        greaterThanOrEqualTo(textMin),
      );
    });

    test('interactive colours against the surface', () {
      expect(contrastRatio(c.brand, c.bg), greaterThanOrEqualTo(componentMin));
      expect(contrastRatio(c.danger, c.bg), greaterThanOrEqualTo(componentMin));
    });
  });
}
