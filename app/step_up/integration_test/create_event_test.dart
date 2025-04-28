import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:step_up/main.dart' as app;
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:step_up/firebase_options.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Create Event Test - Organization', () {
    testWidgets('Creates a new event successfully', (tester) async {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      await FirebaseAuth.instance.signOut();

      app.main();
      await tester.pumpAndSettle();

      // Login
      await tester.enterText(find.byType(TextFormField).at(0), 'sofiamigueltestes@gmail.com');
      await tester.enterText(find.byType(TextFormField).at(1), 'Zxcvbnm!');
      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Verifica que estamos na página da organização (ex: botão de novo evento existe)
      final fab = find.byType(FloatingActionButton);
      expect(fab, findsOneWidget);

      // Abre página de novo evento
      await tester.tap(fab);
      await tester.pumpAndSettle();

      // Preenche os campos
      await tester.enterText(find.widgetWithText(TextFormField, 'Title *'), 'Evento de Teste');
      await tester.enterText(find.widgetWithText(TextFormField, 'Location *'), 'Porto');
      await tester.enterText(find.widgetWithText(TextFormField, 'Volunteers Needed'), '5');
      await tester.enterText(find.widgetWithText(TextFormField, 'Description *'), 'Descrição do evento de teste');

      // Escolhe uma data
      await tester.tap(find.textContaining('Start Date'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      // Carrega em "Save"
      final saveBtn = find.widgetWithText(ElevatedButton, 'Save');
      expect(saveBtn, findsOneWidget);
      await tester.tap(saveBtn);
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Confirma que voltamos à página inicial (volta a aparecer o FAB por exemplo)
      expect(find.byType(FloatingActionButton), findsOneWidget);
    });
  });
}
