import 'package:step_up/auth/firebase_auth/auth_util.dart';
import 'package:flutter/material.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/landing_page_organization/landing_page_organization_widget.dart';

export 'initial_model.dart';

class InitialWidget extends StatefulWidget {
  const InitialWidget({super.key});

  static String routeName = 'Initial';
  static String routePath = '/initial';

  @override
  State<InitialWidget> createState() => _InitialWidgetState();
}

class _InitialWidgetState extends State<InitialWidget> {
  @override
  Widget build(BuildContext context) {
    if (currentUserDocument == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final String? userType = currentUserDocument?.userType;

    if (userType == 'Organization') {

      // Redireciona automaticamente para a página com eventos.
      Future.microtask(() =>
          context.goNamed('OrganizationLandingPage')); // 🚀 Redirecionamento automático
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );

    }

    // Página de voluntário com botão de perfil
    return Scaffold(
      appBar: AppBar(
        title: const Text("Volunteer Page"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Volunteer Page",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 24),
            FFButtonWidget(
              onPressed: () => context.pushNamed('UserProfile'),
              text: 'Ver Perfil',
              options: FFButtonOptions(
                width: 180,
                height: 44,
                color: FlutterFlowTheme.of(context).primary,
                textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                      fontFamily: 'Inter Tight',
                      color: Colors.white,
                    ),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
