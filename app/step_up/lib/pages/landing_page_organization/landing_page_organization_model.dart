import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:step_up/auth/firebase_auth/auth_util.dart';
import 'package:step_up/backend/schema/events_record.dart';

// This model loads events created by the current organization user.
// It listens to changes in the Firestore collection and updates the UI accordingly.
class OrgEventsModel extends ChangeNotifier {
  /// The list of events fetched from Firestore.
  List<EventsRecord> events = [];

  // Subscription to updates from Firestore.
  StreamSubscription? _subscription;

  OrgEventsModel() {
    _subscribeToEvents();
  }

  void _subscribeToEvents() {
    // Query the 'events' collection for documents where 'orgUserRef' matches the current user.
    if (kDebugMode) {
      print('currentUserReference: $currentUserReference');
    } // Debug
    final query = EventsRecord.collection
        .where('user_id', isEqualTo: currentUserReference);
    _subscription = query.snapshots().listen((snapshot) {
      try {
        final now = DateTime.now();
        // 1) Auto‐close any event whose slots are gone or whose end_date has passed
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
          print('Snapshot received with ${snapshot.docs.length} docs');
        }
        events = snapshot.docs.map((doc) {
          if (kDebugMode) {
            print('Doc data: ${doc.data()}');
          }
          return EventsRecord.fromSnapshot(doc);
        }).toList();
        if (kDebugMode) {
          print('Before notifyListeners(), events length: ${events.length}');
        }
        notifyListeners();
        if (kDebugMode) {
          print('After notifyListeners() called');
        }
      } catch (e) {
        if (kDebugMode) {
          print('Error in subscription callback: $e');
        }
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}