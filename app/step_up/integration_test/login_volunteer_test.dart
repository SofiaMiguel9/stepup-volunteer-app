import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:step_up/main.dart' as app;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:step_up/firebase_options.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Login Test - Volunteer', () {
    testWidgets('Sign in with volunteer credentials and redirect check',
        (WidgetTester tester) async {
      // 🔐 Inicializar Firebase manualmente
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );

      // 1. Garantir que está desautenticado
      await FirebaseAuth.instance.signOut();

      // 2. Iniciar a app
      app.main();
      await tester.pumpAndSettle();

      // 3. Procurar os TextFormFields de email e password
      final emailField = find.byType(TextFormField).at(0);
      final passwordField = find.byType(TextFormField).at(1);

      expect(emailField, findsOneWidget);
      expect(passwordField, findsOneWidget);

      // 4. Preencher com os dados do utilizador voluntário
      await tester.enterText(emailField, 'sofia.miguel.coutinho@gmail.com');
      await tester.enterText(passwordField, 'Sofiamiguel2001');

      await tester.pumpAndSettle();

      // 5. Carregar no botão de Sign In
      final signInButton = find.text('Sign In');
      expect(signInButton, findsOneWidget);
      await tester.tap(signInButton);

      // 6. Esperar que redirecione
      await tester.pumpAndSettle(const Duration(seconds: 4));

      // 7. Verificar se foi para a página dos voluntários
expect(find.text('Volunteer Page'), findsAtLeastNWidgets(1));
    });
  });
}
