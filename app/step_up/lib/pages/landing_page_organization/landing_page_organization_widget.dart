import 'package:flutter/material.dart';
import 'package:step_up/flutter_flow/flutter_flow_theme.dart';
import 'package:step_up/flutter_flow/flutter_flow_util.dart';

class LandingPageOrganizationWidget extends StatefulWidget {
  const LandingPageOrganizationWidget({super.key});

  static String routeName = 'OrganizationPage';
  static String routePath = '/organization';

  @override
  State<LandingPageOrganizationWidget> createState() =>
      _LandingPageOrganizationWidgetState();
}

class _LandingPageOrganizationWidgetState
    extends State<LandingPageOrganizationWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      appBar: AppBar(
        title: Text(
          'Your Events',
          style: FlutterFlowTheme.of(context).headlineMedium.override(
                fontFamily: 'Inter Tight',
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
        ),
        backgroundColor: FlutterFlowTheme.of(context).primary,
        elevation: 0,
      ),
      body: Center(
        child: Text(
          'No events yet.',
          style: FlutterFlowTheme.of(context).bodyMedium,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pushNamed('NewEvent'); 
        },
        backgroundColor: FlutterFlowTheme.of(context).primary,
        child: const Icon(Icons.add),
      ),
    );
  }
}
