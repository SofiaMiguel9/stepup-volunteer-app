import '/flutter_flow/flutter_flow_util.dart';
import 'phone_number_sign_in_widget.dart' show PhoneNumberSignInWidget;
import 'package:flutter/material.dart';

class PhoneNumberSignInModel extends FlutterFlowModel<PhoneNumberSignInWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
