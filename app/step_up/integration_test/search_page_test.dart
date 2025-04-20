import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:step_up/main.dart' as app;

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
      expect(find.text('Search'), findsOneWidget); 

      // 3. Find the dropdown by type
      final dropdownFinder = find.byType(DropdownButtonFormField<String>);
      expect(dropdownFinder, findsOneWidget, reason: 'Dropdown must exist');

      // 4. Tap and select an item
      await tester.tap(dropdownFinder);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Environment and Animal Welfare').last);
      await tester.pumpAndSettle();

      // 5. Confirm results...
      expect(find.text('Paw Shelter'), findsOneWidget);
      expect(find.text('Elder Care'), findsOneWidget);
    });

    testWidgets('Filtra eventos por tipo e verifica resultado', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      expect(find.text('Search'), findsOneWidget); // também aqui

      final dropdown = find.byType(DropdownButtonFormField<String>);
      await tester.tap(dropdown);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Education and Youth Support').last);
      await tester.pumpAndSettle();

      // Verifica que só aparecem resultados relacionados
      expect(find.text('Youth Center'), findsOneWidget);
      expect(find.text('Community Care'), findsNothing);
    });
  });
}
