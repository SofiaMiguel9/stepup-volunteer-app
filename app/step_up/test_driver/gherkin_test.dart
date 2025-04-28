import 'package:flutter_gherkin/flutter_gherkin.dart';
import 'package:gherkin/gherkin.dart';
import 'steps/app_steps.dart';

// Runs all Gherkin tests.
// It tells Gherkin which steps to use and where the app is located.
Future<void> main() {
  final config = FlutterTestConfiguration.DEFAULT(appSteps())
    ..targetAppPath = 'test_driver/app.dart'
    ..restartAppBetweenScenarios = true
    ..reporters = [
      ProgressReporter(), // live dots
      TestRunSummaryReporter(), // console summary
      JsonReporter(path: 'build/gherkin'), // ⇒ build/gherkin/report.json
    ];

  return GherkinRunner().execute(config);
}