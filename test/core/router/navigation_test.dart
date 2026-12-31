import 'package:baqalaty/core/di/injection.dart';
import 'package:baqalaty/core/preferences/domain/app_language.dart';
import 'package:baqalaty/core/preferences/presentation/preferences_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_test.dart' show pumpApp;

/// Navigation through the real router and shell: each tab keeps its own stack
/// and selecting a tab flips the bar state.
void main() {
  testWidgets('selecting a tab changes the selected destination', (
    tester,
  ) async {
    await pumpApp(tester);

    expect(find.byIcon(Icons.home_rounded), findsOneWidget);

    await tester.tap(find.byIcon(Icons.grid_view_outlined));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.grid_view_rounded), findsOneWidget);
    expect(find.byIcon(Icons.home_rounded), findsNothing);
  });

  testWidgets('language switch rebuilds the bar labels', (tester) async {
    await pumpApp(tester);
    expect(find.text('الرئيسية'), findsWidgets);

    await getIt<PreferencesCubit>().setLanguage(AppLanguage.en);
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsWidgets);
    expect(find.text('الرئيسية'), findsNothing);
  });

  testWidgets('unknown route shows the error page, not a blank screen', (
    tester,
  ) async {
    await pumpApp(tester);

    getIt<GoRouter>().go('/this/does/not/exist');
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.explore_off_outlined), findsOneWidget);
  });
}
