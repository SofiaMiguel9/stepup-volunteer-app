import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:step_up/backend/schema/events_record.dart';
import 'package:step_up/pages/landing_page_organization/applications_list.dart';

void main() {
  group('ApplicationsListPage widget tests', () {
    late FakeFirebaseFirestore fakeFs;
    late DocumentReference orgUserRef;
    late DocumentReference eventRef;
    late EventsRecord testEvent;
    late DocumentReference userRef1, userRef2;

    setUp(() async {
      // 1) Create a FakeFirestore
      fakeFs = FakeFirebaseFirestore();

      // 2) Seed an organization user (who “owns” the event)
      orgUserRef = fakeFs.collection('users').doc('ORG1');
      await orgUserRef.set({'full_name': 'Org Owner'});

      // 3) Seed two volunteer users
      userRef1 = fakeFs.collection('users').doc('VOL1');
      userRef2 = fakeFs.collection('users').doc('VOL2');
      await userRef1.set({'full_name': 'Emily'});
      await userRef2.set({'full_name': 'Sebastian'});

      // 4) Seed an event document
      eventRef = fakeFs.collection('events').doc('EVT1');
      await eventRef.set({
        'title': 'Test Event',
        'status': 'open',
        'number_of_volunteers_needed': 2,
        'user_id': orgUserRef,
      });
      final eventSnap = await eventRef.get();
      // Build a matching EventsRecord
      testEvent = EventsRecord.fromSnapshot(eventSnap);

      // 5) Seed two applications: one pending, one approved
      await fakeFs.collection('applications').add({
        'user_id': userRef1,
        'event_id': 'EVT1',
        'application_date': Timestamp.fromDate(DateTime(2025, 5, 10)),
        'status': 'pending',
      });
      await fakeFs.collection('applications').add({
        'user_id': userRef2,
        'event_id': 'EVT1',
        'application_date': Timestamp.fromDate(DateTime(2025, 5, 11)),
        'status': 'approved',
      });
    });

    testWidgets('shows both applications and lets me approve the pending one',
        (tester) async {
      // 6) Pump the widget with the fake Firestore
      await tester.pumpWidget(
        MaterialApp(
          home: ApplicationsListPage(
            event: testEvent,
            firestore: fakeFs, // inject fake
          ),
        ),
      );
      // Let streams settle
      await tester.pumpAndSettle();

      // 7) Verify both volunteer names appear
      expect(find.text('Emily'), findsOneWidget);
      expect(find.text('Sebastian'), findsOneWidget);

      // 8) Pending Emily should have approve/reject icons
      expect(find.byIcon(Icons.check), findsOneWidget);
      expect(find.byIcon(Icons.clear), findsOneWidget);

      // Approved Sebastian has no action icons
      // (only one clear/check pair in total)
      expect(find.byIcon(Icons.check).evaluate().length, 1);

      // 9) Tap the “approve” icon
      await tester.tap(find.byIcon(Icons.check));
      await tester.pumpAndSettle();

      // 10) SnackBar appears
      expect(find.text('Application approved'), findsOneWidget);

      // 11) Emily’s row now shows “Applied on May 10, 2025\nStatus: approved”
      expect(
        find.text('Applied on May 10, 2025\nStatus: approved'),
        findsOneWidget,
      );
      // And the pending action buttons for Emily are gone:
      expect(find.byIcon(Icons.check), findsNothing);
      expect(find.byIcon(Icons.clear), findsNothing);

      // 12) Firestore was updated: volunteersNeeded = 1, event closed? no
      final evtSnap = await eventRef.get();
      // Cast the raw Object to a Map<String, dynamic>:
      final data = evtSnap.data()! as Map<String, dynamic>;

      expect(data['number_of_volunteers_needed'], 1);
      expect(data['status'], 'open');
    });
  });
}
