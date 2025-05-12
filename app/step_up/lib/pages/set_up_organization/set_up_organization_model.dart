import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'set_up_organization_widget.dart' show SetUpOrganizationWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SetUpOrganizationModel extends FlutterFlowModel<SetUpOrganizationWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Name2 widget.
  FocusNode? name2FocusNode;
  TextEditingController? name2TextController;
  String? Function(BuildContext, String?)? name2TextControllerValidator;
  // State field(s) for Email2 widget.
  FocusNode? email2FocusNode;
  TextEditingController? email2TextController;
  String? Function(BuildContext, String?)? email2TextControllerValidator;
  // State field(s) for Phone_number2 widget.
  FocusNode? phoneNumber2FocusNode;
  TextEditingController? phoneNumber2TextController;
  String? Function(BuildContext, String?)? phoneNumber2TextControllerValidator;
  // State field(s) for Adress2 widget.
  FocusNode? adress2FocusNode;
  TextEditingController? adress2TextController;
  String? Function(BuildContext, String?)? adress2TextControllerValidator;
  // State field(s) for Password2 widget.
  FocusNode? password2FocusNode;
  TextEditingController? password2TextController;
  late bool password2Visibility;
  String? Function(BuildContext, String?)? password2TextControllerValidator;
  // State field(s) for ConfirmPassword2 widget.
  FocusNode? confirmPassword2FocusNode;
  TextEditingController? confirmPassword2TextController;
  late bool confirmPassword2Visibility;
  String? Function(BuildContext, String?)?
      confirmPassword2TextControllerValidator;

  @override
  void initState(BuildContext context) {
    password2Visibility = false;
    confirmPassword2Visibility = false;
  }

  @override
  void dispose() {
    name2FocusNode?.dispose();
    name2TextController?.dispose();

    email2FocusNode?.dispose();
    email2TextController?.dispose();

    phoneNumber2FocusNode?.dispose();
    phoneNumber2TextController?.dispose();

    adress2FocusNode?.dispose();
    adress2TextController?.dispose();

    password2FocusNode?.dispose();
    password2TextController?.dispose();

    confirmPassword2FocusNode?.dispose();
    confirmPassword2TextController?.dispose();
  }
}
