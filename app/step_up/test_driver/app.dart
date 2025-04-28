// test_driver/app.dart

import 'package:flutter_driver/driver_extension.dart';
import 'package:step_up/main.dart' as app;

// Test mode for Flutter Driver tests.
void main() {
  // 1️⃣ Enable Flutter Driver extension to allow the app to listen to driver commands.
  enableFlutterDriverExtension();
  // 2️⃣ Call the main function of the app to start it.
  app.main();
}
