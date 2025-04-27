// THIS FILE RUNS ON THE HOST COMPUTER.  
import 'package:gherkin/gherkin.dart';
import 'package:flutter_gherkin/flutter_gherkin.dart';
import 'steps/host_steps.dart';          // UI-only steps (pure Dart)

Future<void> main() async {
  final config = FlutterTestConfiguration.DEFAULT(hostSteps())
    ..features = [RegExp(r"features/.*\.feature")]
    ..targetAppPath = 'test_driver/app.dart'    // what to install on device
    ..restartAppBetweenScenarios = true
    ..reporters = [
      ProgressReporter(),            // live dots
      TestRunSummaryReporter(),      // scenario summary
      JsonReporter(path: 'build/gherkin'),
    ];

  await GherkinRunner().execute(config);
}
