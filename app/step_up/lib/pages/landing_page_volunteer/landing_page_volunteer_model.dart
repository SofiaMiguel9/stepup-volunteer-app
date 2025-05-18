import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:step_up/backend/schema/events_record.dart';

// This class keeps track of events and filters for the volunteer landing page.
// It listens to Firestore for real-time updates and applies filters based on user input.
// It uses ChangeNotifier to notify the UI when data changes.
class LandingPageVolunteerModel extends ChangeNotifier {
  // All events from Firestore.
  List<EventsRecord> events = [];

  // List of events after filtering.
  List<EventsRecord> filteredEvents = [];

  // Listenes to Firestore updates.
  StreamSubscription? _subscription;

  // Filter criteria.
  String searchKeyword = '';
  String? selectedEventType;

  LandingPageVolunteerModel() {
    _subscribeToEvents();
  }

  // Start listening to all 'open' events in Firestore.
  // This will update the events list whenever there are changes in Firestore.
  // It also applies existing filters to the events.
  void _subscribeToEvents() {
    // Query: fetch all events with status "open".
    final query = EventsRecord.collection.where('status', isEqualTo: 'open');
    _subscription = query.snapshots().listen((snapshot) {
      final now = DateTime.now();
      // 1) Auto‐close logic
      for (final doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final int needed = data['number_of_volunteers_needed'] as int? ?? 0;
        final Timestamp? ts = data['end_date'] as Timestamp?;
        final bool ended = ts != null && ts.toDate().isBefore(now);
        final String status = data['status'] as String? ?? 'open';

        if ((needed <= 0 || ended) && status != 'closed') {
          doc.reference.update({'status': 'closed'});
        }
      }

      if (kDebugMode) {
        print(
            'Volunteer Model: Snapshot received with ${snapshot.docs.length} docs');
      }
      // Convert Firestore documents to event records.
      events =
          snapshot.docs.map((doc) => EventsRecord.fromSnapshot(doc)).toList();
      // Apply existing filters.
      applyFilters();
    });
  }

  // Filter events based on search keyword and selected event type.
  void applyFilters() {
    filteredEvents = events.where((event) {
      final matchesKeyword = searchKeyword.isEmpty ||
          event.title.toLowerCase().contains(searchKeyword.toLowerCase()) ||
          event.location.toLowerCase().contains(searchKeyword.toLowerCase()) ||
          event.description.toLowerCase().contains(searchKeyword.toLowerCase());
      final matchesType =
          (selectedEventType == null || selectedEventType!.isEmpty)
              ? true
              : event.eventType == selectedEventType;
      return matchesKeyword && matchesType;
    }).toList();
    notifyListeners();
  }

  // Update the search word and re-filter events.
  void updateSearchKeyword(String keyword) {
    searchKeyword = keyword;
    applyFilters();
  }

  // Update the selected event type and re-filter.
  void updateSelectedEventType(String? type) {
    selectedEventType = type;
    applyFilters();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}