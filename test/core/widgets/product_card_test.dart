import 'package:baqalaty/core/widgets/product_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_with_theme.dart';

void main() {
  Future<void> pumpCard(
    WidgetTester tester, {
    required bool isAvailable,
    required VoidCallback onTap,
  }) async {
    await pumpWithTheme(
      tester,
      Center(
        child: SizedBox(
          width: 180,
          child: ProductCard(
            title: 'white cheese',
            unitLabel: 'kilo',
            priceLabel: '150 EGP',
            isAvailable: isAvailable,
            onTap: onTap,
          ),
        ),
      ),
    );
  }

  testWidgets('an available card is tappable', (tester) async {
    var taps = 0;
    await pumpCard(tester, isAvailable: true, onTap: () => taps++);

    await tester.tap(find.text('white cheese'));
    expect(taps, 1);
  });

  testWidgets('an out-of-stock card is not tappable and shows no add button', (
    tester,
  ) async {
    var taps = 0;
    await pumpCard(tester, isAvailable: false, onTap: () => taps++);

    await tester.tap(find.text('white cheese'));
    expect(taps, 0);
    expect(find.byIcon(Icons.add_rounded), findsNothing);
  });
}
