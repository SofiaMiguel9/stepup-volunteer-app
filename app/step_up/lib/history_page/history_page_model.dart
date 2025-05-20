  import 'package:cloud_firestore/cloud_firestore.dart';
  import 'package:flutter/material.dart';
  import '/backend/schema/applications_record.dart';
  import '/backend/schema/events_record.dart';
  import '/auth/firebase_auth/auth_util.dart';

  class HistoryPageModel extends ChangeNotifier {
    List<ApplicationsRecord> _applications = [];
    Map<String, EventsRecord> _eventsMap = {};
    bool _isLoading = true;

    List<ApplicationsRecord> get applications => _applications;
    Map<String, EventsRecord> get eventsMap => _eventsMap;
    bool get isLoading => _isLoading;

    HistoryPageModel() {
      loadUserHistory();
    }

    Future<void> loadUserHistory() async {
    _isLoading = true;
    notifyListeners();

    try {
      final appsSnap = await FirebaseFirestore.instance
        .collection('applications')
        .where('user_id', isEqualTo: currentUserReference)
        .where('status', isEqualTo: 'approved') 
        .orderBy('application_date', descending: true)
        .get();

      var allApplications = appsSnap.docs
          .map((doc) => ApplicationsRecord.fromSnapshot(doc))
          .toList();

      final eventIds = allApplications.map((app) => app.eventId).whereType<String>().toList();

      if (eventIds.isNotEmpty) {
        final eventsSnap = await FirebaseFirestore.instance
            .collection('events')
            .where(FieldPath.documentId, whereIn: eventIds)
            .where('status', isEqualTo: 'closed')
            .get();

        _eventsMap = {
          for (var doc in eventsSnap.docs)
            doc.id: EventsRecord.fromSnapshot(doc)
        };

        _applications = allApplications
            .where((app) => _eventsMap.containsKey(app.eventId))
            .toList();
      } else {
        _eventsMap = {};
        _applications = [];
      }
    } catch (e) {
      print('Error loading history: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

    void dispose() {
      _applications.clear();
      _eventsMap.clear();
    }
  }