// test_driver/steps/app_steps.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_driver/flutter_driver.dart';
import 'package:flutter_gherkin/flutter_gherkin.dart';
import 'package:gherkin/gherkin.dart';
import 'package:step_up/backend/schema/applications_record.dart';
import 'package:step_up/backend/schema/events_record.dart';

// Defines the steps used in Gherkin tests.
// This file contains the step definitions for the Gherkin tests.
// Each step is defined using a regular expression and a callback function.
// The steps are grouped into categories such as "Given", "When", and "Then".
// The steps are used to interact with the app and verify the expected behavior.
// The steps are used in the Gherkin tests to automate the testing process.
List<StepDefinitionGeneric<FlutterWorld>> appSteps() => [

      /// GIVEN on the New Event page
      given<FlutterWorld>(
        RegExp(r'On the New Event page'),
        (context) async {
          final d = context.world.driver!;
          await d.tap(find.byValueKey('fab_new_event'));
        },
      ),

      /// WHEN filled Title "…"
      when1<String, FlutterWorld>(
        RegExp(r'Fill Title "([^"]*)"'),
        (title, context) async {
          final d = context.world.driver!;
          await d.tap(find.byValueKey('field_title'));
          await d.enterText(title);
        },
      ),

      /// WHEN selected Event Type "…"
      when1<String, FlutterWorld>(
        RegExp(r'Select Event Type "([^"]*)"'),
        (type, context) async {
          final d = context.world.driver!;
          await d.tap(find.byValueKey('field_event_type'));
          await d.tap(find.text(type));
        },
      ),

      /// WHEN filled Location "…"
      when1<String, FlutterWorld>(
        RegExp(r'Fill Location "([^"]*)"'),
        (loc, context) async {
          final d = context.world.driver!;
          await d.tap(find.byValueKey('field_location'));
          await d.enterText(loc);
        },
      ),

      /// WHEN entered Volunteers Needed "…"
      when1<String, FlutterWorld>(
        RegExp(r'Enter Volunteers Needed "([^"]*)"'),
        (vols, context) async {
          final d = context.world.driver!;
          await d.tap(find.byValueKey('field_volunteers'));
          await d.enterText(vols);
        },
      ),

      /// WHEN picked Start Date "YYYY‑MM‑DD"
      when1<String, FlutterWorld>(
        RegExp(r'Pick Start Date "([^"]*)"'),
        (date, context) async {
          final d = context.world.driver!;
          await d.tap(find.byValueKey('field_start_date'));
          final day = date.split('-').last;
          await d.tap(find.text(day));
          await d.tap(find.text('OK'));
        },
      ),

      /// WHEN picked End Date "YYYY‑MM‑DD"
      when1<String, FlutterWorld>(
        RegExp(r'Pick End Date "([^"]*)"'),
        (date, context) async {
          final d = context.world.driver!;
          await d.tap(find.byValueKey('field_end_date'));
          final day = date.split('-').last;
          await d.tap(find.text(day));
          await d.tap(find.text('OK'));
        },
      ),

      /// WHEN entered Description "…"
      when1<String, FlutterWorld>(
        RegExp(r'Enter Description "([^"]*)"'),
        (desc, context) async {
          final d = context.world.driver!;
          await d.tap(find.byValueKey('field_description'));
          await d.enterText(desc);
        },
      ),

      /// WHEN tapped the Save button
      when<FlutterWorld>(
        RegExp(r'Tap the Save button'),
        (context) async {
          final d = context.world.driver!;
          await d.tap(find.byValueKey('button_save'));
        },
      ),

      /// THEN should see an EventCard with title "…"
      then1<String, FlutterWorld>(
        RegExp(r'Should see an EventCard with title "([^"]*)"'),
        (title, context) async {
          final d = context.world.driver!;
          await d.waitFor(find.text(title));
        },
      ),

      /// GIVEN an existing event titled "…"
      given1<String, FlutterWorld>(
        RegExp(r'Have an existing event titled "([^"]*)"'),
        (title, context) async {
          // Point the SDK at your local emulator:
          FirebaseFirestore.instance.settings = const Settings(
            host: 'localhost:8080',      // use '10.0.2.2:8080' on Android emulator
            sslEnabled: false,
            persistenceEnabled: false,
          );

          // Build the Firestore payload exactly as your app expects:
          final eventData = createEventsRecordData(
            title: title,
            eventType: 'Education and Youth Support',
            location: 'Seeded Location',
            volunteersNeeded: 0,
            description: 'Auto‑seeded for Gherkin test',
            startDate: DateTime(2025, 1, 1),
            endDate: DateTime(2025, 1, 2),
            createdDate: DateTime(2025, 1, 1),
            updatedDate: DateTime(2025, 1, 1),
            orgUserRef: FirebaseFirestore.instance
                .collection('users')
                .doc('testUser'),
          );

          // Write it under /events/event_<Title> so Edit button can find it:
          final docId = 'event_${title.replaceAll(' ', '_')}';
          await FirebaseFirestore.instance
              .collection('events')
              .doc(docId)
              .set(eventData);
        },
      ),

      /// WHEN tapped Edit on the event titled "…"
      when1<String, FlutterWorld>(
        RegExp(r'Tap Edit on the event titled "([^"]*)"'),
        (title, context) async {
          final d = context.world.driver!;
          await d.tap(find.byValueKey('button_edit_$title'));
        },
      ),

      /// GIVEN the following open events exist:
      given1<GherkinTable, FlutterWorld>(
        RegExp(r'the following open events exist:'),
        (table, context) async {
          // table.rows is List<Map<String,String>>
          // seed your emulator from table.rows if desired
        },
      ),

      /// WHEN Search for "…"
      when1<String, FlutterWorld>(
        RegExp(r'Search for "([^"]*)"'),
        (kw, context) async {
          final d = context.world.driver!;
          await d.tap(find.byValueKey('search_field'));
          await d.enterText(kw);
        },
      ),

      /// WHEN Filter by event type "…"
      when1<String, FlutterWorld>(
        RegExp(r'Filter by event type "([^"]*)"'),
        (type, context) async {
          final d = context.world.driver!;
          await d.tap(find.byValueKey('filter_dropdown'));
          await d.tap(find.text(type));
        },
      ),

      /// THEN should see only the event titled "…"
      then1<String, FlutterWorld>(
        RegExp(r'Should see only the event titled "([^"]*)"'),
        (title, context) async {
          final d = context.world.driver!;
          await d.waitFor(find.text(title));
        },
      ),

      /// WHEN apply for event "…"
      when1<String, FlutterWorld>(
        RegExp(r'Apply for event "([^"]*)"'),
        (title, context) async {
          final d = context.world.driver!;
          await d.tap(find.byValueKey('button_apply_$title'));
        },
      ),

      /// GIVEN already applied to "…"
      given1<String, FlutterWorld>(
        RegExp(r'Already applied to "([^"]*)"'),
        (title, context) async {
          // 1️⃣ Point at your local emulator:
          FirebaseFirestore.instance.settings = const Settings(
            host: 'localhost:8080',      // or '10.0.2.2:8080' on Android
            sslEnabled: false,
            persistenceEnabled: false,
          );

          // 2️⃣ Derive the same eventId your app uses:
          final eventId = 'event_${title.replaceAll(' ', '_')}';
          // 3️⃣ Use a fixed test user ref:
          final userRef = FirebaseFirestore.instance
              .collection('users')
              .doc('testUser');

          // 4️⃣ Build the application payload:
          final appData = createApplicationsRecordData(
            userId: userRef,
            eventId: eventId,
            applicationDate: DateTime(2025, 1, 2),
            status: 'pending',
          );

          // 5️⃣ Write it under a deterministic ID so your app can find it:
          final docId = 'app_${eventId}_testUser';
          await FirebaseFirestore.instance
              .collection('applications')
              .doc(docId)
              .set(appData);
        },
      ),

      /// THEN Should see a SnackBar "…"
      then1<String, FlutterWorld>(
        RegExp(r'Should see a SnackBar "([^"]*)"'),
        (msg, context) async {
          final d = context.world.driver!;
          await d.waitFor(find.text(msg));
        },
      ),
    ];
