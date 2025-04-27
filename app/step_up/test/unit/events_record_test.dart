import 'package:flutter_test/flutter_test.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:step_up/backend/schema/events_record.dart';
import 'utils/fakes.dart';

void main() {
  group('EventsRecord.fromSnapshot', () {
    test('defaults when snapshot is empty', () {
      final rec = EventsRecord.fromSnapshot(FakeSnapshot({}));
      expect(rec.title, '');
      expect(rec.eventType, '');
      expect(rec.location, '');
      expect(rec.volunteersNeeded, 0);
      expect(rec.startDate, isNull);
      expect(rec.endDate, isNull);
      expect(rec.description, '');
      expect(rec.createdDate, isNull);
      expect(rec.updatedDate, isNull);
      expect(rec.orgUserRef, isNull);
    });

    test('parses Timestamp fields correctly', () {
      final now = DateTime.now();
      final ts = Timestamp.fromDate(now);
      final snap = FakeSnapshot({
        'start_date': ts,
        'end_date': ts,
        'created_date': ts,
        'updated_date': ts,
      });
      final rec = EventsRecord.fromSnapshot(snap);
      expect(rec.startDate, now);
      expect(rec.endDate, now);
      expect(rec.createdDate, now);
      expect(rec.updatedDate, now);
    });
  });

  group('createEventsRecordData', () {
    test('removes nulls and maps fields', () {
      final now = DateTime(2025, 4, 1, 10, 0);
      final fakeRef = FakeDocumentReference();
      final map = createEventsRecordData(
        title: 'Title A',
        eventType: 'Type X',
        location: 'Loc 1',
        volunteersNeeded: 5,
        description: 'Desc',
        status: 'open',
        createdDate: now,
        updatedDate: null,
        startDate: now,
        endDate: null,
        orgUserRef: fakeRef,
      );

      expect(map['title'], 'Title A');
      expect(map['event_type'], 'Type X');
      expect(map['location'], 'Loc 1');
      expect(map['number_of_volunteers_needed'], 5);
      expect(map['description'], 'Desc');
      expect(map['status'], 'open');
      expect(map['created_date'], now);
      // Should not send null
      expect(map.containsKey('updated_date'), isFalse);
      expect(map['start_date'], now);
      // Should not send null
      expect(map.containsKey('end_date'), isFalse);
    });
  });
}
