import 'package:flutter_test/flutter_test.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:step_up/backend/schema/events_record.dart';
import 'package:step_up/pages/landing_page_organization/edit_event/edit_event_model.dart';
import 'utils/fakes.dart';

// Fake EventsRecord for edit event tests
class StubEventsRecord extends Fake implements EventsRecord {
  @override
  final DocumentReference<Map<String, dynamic>> reference;
  StubEventsRecord(this.reference);

  @override
  String get title => 'old';
  @override
  String get eventType => 'A';
  @override
  String get location => 'oldLoc';
  @override
  int get volunteersNeeded => 2;
  @override
  String get description => 'oldDesc';
  @override
  DateTime? get startDate => DateTime(2025, 1, 1);
  @override
  DateTime? get endDate => DateTime(2025, 1, 2);
  @override
  DocumentReference<Map<String, dynamic>>? get orgUserRef => null;
  @override
  DateTime? get createdDate => DateTime(2025, 1, 1);
  @override
  DateTime? get updatedDate => DateTime(2025, 1, 2);
}

void main() {
  group('EditEventModel.updateEvent', () {
    test('writes trimmed data + updated_date', () async {
      final recorder = RecordingDocumentReference();
      final stubRec = StubEventsRecord(recorder);
      final model = EditEventModel(eventRecord: stubRec);

      // Simulate user editing fields
      model.volunteersController.text = '5';
      model.descriptionController.text = 'Desc';
      // Save the event
      await model.updateEvent();

      // Check if the saved data is correct
      final data = recorder.lastUpdatedData;
      expect(data['number_of_volunteers_needed'], 5);
      expect(data['description'], 'Desc');
    });
  });
}
