import 'package:baqalaty/core/widgets/app_button.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_with_theme.dart';

void main() {
  testWidgets('a loading button cannot be pressed again', (tester) async {
    var taps = 0;
    await pumpWithTheme(
      tester,
      AppButton(label: 'checkout', isLoading: true, onPressed: () => taps++),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('checkout'), findsNothing);

    await tester.tap(find.byType(AppButton));
    expect(taps, 0);
  });

  testWidgets('a disabled button does nothing when tapped', (tester) async {
    await pumpWithTheme(tester, const AppButton(label: 'pay', onPressed: null));

    await tester.tap(find.byType(AppButton));
    expect(find.text('pay'), findsOneWidget);
  });
}
