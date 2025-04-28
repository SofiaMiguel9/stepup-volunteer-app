import 'package:flutter/material.dart';
import 'package:step_up/backend/schema/events_record.dart';

// This model is used for editing an existing event.
class EditEventModel extends ChangeNotifier {
  final EventsRecord eventRecord;

  late final TextEditingController titleController;
  late final TextEditingController locationController;
  late final TextEditingController volunteersController;
  late final TextEditingController descriptionController;
  late String eventType;
  DateTime? startDate;
  DateTime? endDate;
  DateTime? createdDate;

  EditEventModel({required this.eventRecord}) {
    titleController = TextEditingController(text: eventRecord.title);
    locationController = TextEditingController(text: eventRecord.location);
    volunteersController =
        TextEditingController(text: eventRecord.volunteersNeeded.toString());
    descriptionController =
        TextEditingController(text: eventRecord.description);
    eventType = eventRecord.eventType;
    startDate = eventRecord.startDate;
    endDate = eventRecord.endDate;
    createdDate = eventRecord.createdDate;
  }

  @override
  void dispose() {
    titleController.dispose();
    locationController.dispose();
    volunteersController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  // Updates the event document in Firestore.
  Future<void> updateEvent() async {
    final volunteersNeeded = int.tryParse(volunteersController.text) ?? 0;
    final updatedData = createEventsRecordData(
        title: titleController.text.trim(),
        eventType: eventType,
        location: locationController.text.trim(),
        volunteersNeeded: volunteersNeeded,
        startDate: startDate,
        endDate: endDate,
        description: descriptionController.text.trim(),
        orgUserRef: eventRecord.orgUserRef,
        updatedDate: DateTime.now());
    await eventRecord.reference.update(updatedData);
  }
}