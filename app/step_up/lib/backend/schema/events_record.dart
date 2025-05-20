import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/util/firestore_util.dart';
import '/flutter_flow/flutter_flow_util.dart';

// A function type that builds a record from a Firestore snapshot
// This is used to convert Firestore data into a Dart object.
typedef RecordBuilder<T> = T Function(DocumentSnapshot snapshot);

// This class is for working with an Event document from and to Firestore.
class EventsRecord {
  EventsRecord._(
    this.reference,
    this.snapshotData,
  ) {
    _initializeFields();
  }

  // Reference to the Firestore document
  // This is used to get the document reference for the event.
  // It is used to update or delete the document in Firestore. 
  final DocumentReference reference;
  final Map<String, dynamic> snapshotData;

  // Fields
  String _title = '';
  String get title => _title;

  String _eventType = '';
  String get eventType => _eventType;

  String _location = '';
  String get location => _location;

  int _volunteersNeeded = 0;
  int get volunteersNeeded => _volunteersNeeded;

  DateTime? _startDate;
  DateTime? get startDate => _startDate;

  DateTime? _endDate;
  DateTime? get endDate => _endDate;

  String _description = '';
  String get description => _description;

  DateTime? _createdDate;
  DateTime? get createdDate => _createdDate;

  DateTime? _updatedDate;
  DateTime? get updatedDate => _updatedDate;

  // For referencing the org user who created it.
  DocumentReference? _orgUserRef;
  DocumentReference? get orgUserRef => _orgUserRef;

  // This is used to get the status of the event.
  // It can be 'open', 'closed', etc.
  // It is used to filter events based on their status.
  String _status = '';
  String get status => _status;

  void _initializeFields() {
    _title = snapshotData['title'] ?? '';
    _eventType = snapshotData['event_type'] ?? '';
    _location = snapshotData['location'] ?? '';
    _volunteersNeeded = snapshotData['number_of_volunteers_needed'] ?? 0;
    _startDate = snapshotData['start_date'] == null
        ? null
        : snapshotData['start_date'] is Timestamp
            ? (snapshotData['start_date'] as Timestamp).toDate()
            : snapshotData['start_date'] as DateTime?;
    _endDate = snapshotData['end_date'] == null
        ? null
        : snapshotData['end_date'] is Timestamp
            ? (snapshotData['end_date'] as Timestamp).toDate()
            : snapshotData['end_date'] as DateTime?;
    _createdDate = snapshotData['created_date'] == null
        ? null
        : snapshotData['created_date'] is Timestamp
            ? (snapshotData['created_date'] as Timestamp).toDate()
            : snapshotData['created_date'] as DateTime?;
    _updatedDate = snapshotData['updated_date'] == null
        ? null
        : snapshotData['updated_date'] is Timestamp
            ? (snapshotData['updated_date'] as Timestamp).toDate()
            : snapshotData['updated_date'] as DateTime?;
    _description = snapshotData['description'] ?? '';
    _orgUserRef = snapshotData['user_id'];
    _status = snapshotData['status'] ?? 'open';
  }

  // Collection reference
  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('events');

  static Stream<EventsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EventsRecord.fromSnapshot(s));

  static Future<EventsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EventsRecord.fromSnapshot(s));

  static EventsRecord fromSnapshot(DocumentSnapshot snapshot) {
    return EventsRecord._(
      snapshot.reference,
      mapFromFirestore(snapshot.data() as Map<String, dynamic>),
    );
  }

  @override
  String toString() =>
      'EventsRecord(reference: ${reference.path}, data: $snapshotData)';
}

// This function creates the data map needed to add or update an event in Firestore.
// It takes the event details as parameters and returns a map with the data.
// The map is formatted to match the Firestore document structure.
Map<String, dynamic> createEventsRecordData({
  required String title,
  required String eventType,
  required String location,
  required int volunteersNeeded,
  DateTime? createdDate,
  DateTime? updatedDate,
  DateTime? startDate,
  DateTime? endDate,
  required String description,
  DocumentReference? orgUserRef,
  String status = "open",
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'event_type': eventType,
      'location': location,
      'number_of_volunteers_needed': volunteersNeeded,
      'start_date': startDate,
      'end_date': endDate,
      'description': description,
      'user_id': orgUserRef,
      'status': status,
      'created_date': createdDate,
      'updated_date': updatedDate
    }.withoutNulls,
  );
  return firestoreData;
}
