import 'package:flutter/material.dart';
import 'package:step_up/auth/firebase_auth/auth_util.dart';
import 'package:step_up/backend/schema/events_record.dart';

// This model is used for creating a new event.
class NewEventModel extends ChangeNotifier {
  // Controllers for form fields.
  final TextEditingController titleController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController volunteersController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  // Selected event type and dates.
  String eventType = 'Healthcare and Elderly Care';
  DateTime? startDate;
  DateTime? endDate;

  @override
  void dispose() {
    titleController.dispose();
    locationController.dispose();
    volunteersController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  // Validates and saves the new event to Firestore.
  Future<void> saveEvent(BuildContext context) async {
    if (titleController.text.trim().isEmpty ||
        locationController.text.trim().isEmpty ||
        descriptionController.text.trim().isEmpty ||
        startDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all required fields.')),
      );
      return;
    }

    final int volunteersNeeded = int.tryParse(volunteersController.text) ?? 0;
    final eventData = createEventsRecordData(
        title: titleController.text.trim(),
        eventType: eventType,
        location: locationController.text.trim(),
        volunteersNeeded: volunteersNeeded,
        startDate: startDate,
        endDate: endDate,
        description: descriptionController.text.trim(),
        orgUserRef: currentUserReference,
        createdDate: DateTime.now());

    await EventsRecord.collection.doc().set(eventData);
  }
}