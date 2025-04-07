import 'package:step_up/auth/firebase_auth/auth_util.dart';

import '../pages/landing_page_organization/landing_page_organization_widget.dart';
import 'package:flutter/material.dart';
export 'initial_model.dart';

class InitialWidget extends StatefulWidget {
  const InitialWidget({super.key});

  static String routeName = 'Initial';
  static String routePath = '/initial';

  @override
  State<InitialWidget> createState() => _InitialWidgetState();
}

// class _InitialWidgetState extends State<InitialWidget> {
//   late InitialModel _model;

//   final scaffoldKey = GlobalKey<ScaffoldState>();

//   @override
//   void initState() {
//     super.initState();
//     _model = createModel(context, () => InitialModel());
//   }

//   @override
//   void dispose() {
//     _model.dispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         FocusScope.of(context).unfocus();
//         FocusManager.instance.primaryFocus?.unfocus();
//       },
//       child: Scaffold(
//         key: scaffoldKey,
//         backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
//         appBar: AppBar(
//           backgroundColor: FlutterFlowTheme.of(context).primary,
//           automaticallyImplyLeading: false,
//           title: Text(
//             'Initial',
//             style: FlutterFlowTheme.of(context).headlineMedium.override(
//                   fontFamily: 'Inter Tight',
//                   color: Colors.white,
//                   fontSize: 22.0,
//                   letterSpacing: 0.0,
//                 ),
//           ),
//           actions: const [],
//           centerTitle: false,
//           elevation: 2.0,
//         ),
//         body: SafeArea(
//           top: true,
//           child: Column(
//             mainAxisSize: MainAxisSize.max,
//             children: [
//               FFButtonWidget(
//                 onPressed: () async {
//                   context.pushNamed(SignInWidget.routeName);
//                 },
//                 text: 'Quit',
//                 options: FFButtonOptions(
//                   height: 40.0,
//                   padding: const EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
//                   iconPadding:
//                       const EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
//                   color: FlutterFlowTheme.of(context).primary,
//                   textStyle: FlutterFlowTheme.of(context).titleSmall.override(
//                         fontFamily: 'Inter Tight',
//                         color: Colors.white,
//                         letterSpacing: 0.0,
//                       ),
//                   elevation: 0.0,
//                   borderRadius: BorderRadius.circular(8.0),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class _InitialWidgetState extends State<InitialWidget> {
  @override
  Widget build(BuildContext context) {
    // Wait for the currentUserDocument to be loaded.
    // If it's still null, display a loading spinner.
    if (currentUserDocument == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final String? userType = currentUserDocument?.userType;

    if (userType == 'Organization') {
      return const OrganizationLandingPage();
    } else {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Volunteer Page"),
          centerTitle: true,
        ),
        body: const Center(
          child: Text(
            "Volunteer Page",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
          ),
        ),
      );
    }
  }
}
