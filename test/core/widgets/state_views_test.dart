import 'package:baqalaty/core/widgets/app_button.dart';
import 'package:baqalaty/core/widgets/state_views.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/pump_with_theme.dart';

void main() {
  testWidgets('empty state shows its action and calls it', (tester) async {
    var tapped = false;
    await pumpWithTheme(
      tester,
      EmptyStateView(
        title: 'cart is empty',
        message: 'add something',
        actionLabel: 'browse',
        onAction: () => tapped = true,
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('cart is empty'), findsOneWidget);
    await tester.tap(find.text('browse'));
    expect(tapped, isTrue);
  });

  testWidgets('error state always offers a retry', (tester) async {
    var retried = false;
    await pumpWithTheme(
      tester,
      ErrorStateView(message: 'no connection', onRetry: () => retried = true),
    );
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('no connection'), findsOneWidget);
    await tester.tap(find.byType(AppButton));
    expect(retried, isTrue);
  });
}
