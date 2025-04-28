import 'package:flutter_test/flutter_test.dart';
import 'package:step_up/backend/schema/applications_record.dart';
import 'utils/fakes.dart';

void main() {
  group('createApplicationsRecordData', () {
    test('maps all non-null fields', () {
      final now = DateTime(2025, 1, 1);
      final fakeRef = FakeDocumentReference();
      final map = createApplicationsRecordData(
        userId: fakeRef,
        eventId: 'evt1',
        applicationDate: now,
        status: 'pending',
      );
      expect(map['user_id'], fakeRef);
      expect(map['event_id'], 'evt1');
      expect(map['application_date'], now);
      expect(map['status'], 'pending');
    });
  });
}
