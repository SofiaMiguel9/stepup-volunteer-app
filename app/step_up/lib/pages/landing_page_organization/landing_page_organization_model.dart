import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:step_up/auth/firebase_auth/auth_util.dart';
import 'package:step_up/backend/schema/events_record.dart';

class OrgEventsModel extends ChangeNotifier {
  /// The list of events fetched from Firestore.
  List<EventsRecord> events = [];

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
        .where('orgUserRef', isEqualTo: currentUserReference);
    _subscription = query.snapshots().listen((snapshot) {
      try {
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
