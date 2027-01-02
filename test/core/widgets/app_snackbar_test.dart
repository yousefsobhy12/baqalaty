import 'package:baqalaty/core/widgets/app_snackbar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_with_theme.dart';

/// The snackbar rules that are easy to break: one at a time, an action that
/// runs, and a message that goes away by itself.
void main() {
  tearDown(AppSnackbar.dismiss);

  Widget host({required VoidCallback onFirst, required VoidCallback onSecond}) {
    return Builder(
      builder: (context) {
        return Column(
          children: <Widget>[
            TextButton(onPressed: onFirst, child: const Text('show-first')),
            TextButton(onPressed: onSecond, child: const Text('show-second')),
          ],
        );
      },
    );
  }

  testWidgets('a new message replaces the current one instead of queueing', (
    tester,
  ) async {
    await pumpWithTheme(
      tester,
      host(
        onFirst: () => AppSnackbar.show(
          tester.element(find.text('show-first')),
          message: 'first message',
          duration: const Duration(seconds: 2),
        ),
        onSecond: () => AppSnackbar.show(
          tester.element(find.text('show-second')),
          message: 'second message',
          duration: const Duration(seconds: 2),
        ),
      ),
    );

    await tester.tap(find.text('show-first'));
    await tester.pump();
    expect(find.text('first message'), findsOneWidget);

    await tester.tap(find.text('show-second'));
    await tester.pump();

    expect(find.text('first message'), findsNothing);
    expect(find.text('second message'), findsOneWidget);

    AppSnackbar.dismiss();
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('the action runs and closes the message', (tester) async {
    var tapped = false;
    await pumpWithTheme(
      tester,
      Builder(
        builder: (context) {
          return TextButton(
            onPressed: () => AppSnackbar.show(
              context,
              message: 'removed from cart',
              actionLabel: 'Undo',
              onAction: () => tapped = true,
            ),
            child: const Text('show'),
          );
        },
      ),
    );

    await tester.tap(find.text('show'));
    await tester.pump();
    expect(find.text('removed from cart'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pump();

    expect(tapped, isTrue);
    expect(find.text('removed from cart'), findsNothing);

    AppSnackbar.dismiss();
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('it disappears on its own when the countdown ends', (
    tester,
  ) async {
    await pumpWithTheme(
      tester,
      host(
        onFirst: () => AppSnackbar.show(
          tester.element(find.text('show-first')),
          message: 'first message',
          duration: const Duration(seconds: 2),
        ),
        onSecond: () {},
      ),
    );

    await tester.tap(find.text('show-first'));
    await tester.pump();
    expect(find.text('first message'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pump();

    expect(find.text('first message'), findsNothing);
  });
}
