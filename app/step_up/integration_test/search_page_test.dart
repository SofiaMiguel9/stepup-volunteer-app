import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:kind_force/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Search Page Integration Tests', () {
    testWidgets('Basic flow: checks UI elements and taps Filter', (
      WidgetTester tester,
    ) async {
      // 1. Launch the app
      app.main();
      await tester.pumpAndSettle();

      // 2. Confirm we are on the SearchPage
      final appBarFinder = find.widgetWithText(AppBar, 'Search');
      expect(appBarFinder, findsOneWidget);

      // 3. Enter text or do other checks...
      // 4. Find the dropdown by type
      final dropdownFinder = find.byType(DropdownButtonFormField<String>);
      expect(dropdownFinder, findsOneWidget, reason: 'Dropdown must exist');

      // 5. Tap and select an item
      await tester.tap(dropdownFinder);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Environment and Animal Welfare').last);
      await tester.pumpAndSettle();

      // 6. Confirm results...
    });
  });
}
