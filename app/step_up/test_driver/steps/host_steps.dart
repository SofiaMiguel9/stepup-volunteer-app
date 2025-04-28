// PURE DART — may use flutter_driver, but NOT package:flutter or plugins.

import 'package:flutter_driver/flutter_driver.dart';
import 'package:flutter_gherkin/flutter_gherkin.dart';
import 'package:gherkin/gherkin.dart';

List<StepDefinitionGeneric<FlutterWorld>> hostSteps() => [

  given<FlutterWorld>(
    RegExp(r'App is running'),
    (context) async {
      final d = context.world.driver!;
      await d.waitFor(find.byType('Scaffold'));   // sanity ping
    },
  ),

];
