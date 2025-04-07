import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/util/firestore_util.dart'; 
import '/flutter_flow/flutter_flow_util.dart';

typedef RecordBuilder<T> = T Function(DocumentSnapshot snapshot);

class EventsRecord {
  EventsRecord._(
    this.reference,
    this.snapshotData,
  ) {
    _initializeFields();
  }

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

  // For referencing the org user who created it.
  DocumentReference? _orgUserRef;
  DocumentReference? get orgUserRef => _orgUserRef;

  void _initializeFields() {
    _title = snapshotData['title'] ?? '';
    _eventType = snapshotData['eventType'] ?? '';
    _location = snapshotData['location'] ?? '';
    _volunteersNeeded = snapshotData['volunteersNeeded'] ?? 0;
    _startDate = snapshotData['startDate'] == null
        ? null
        : snapshotData['startDate'] is Timestamp
            ? (snapshotData['startDate'] as Timestamp).toDate()
            : snapshotData['startDate'] as DateTime?;
    _endDate = snapshotData['endDate'] == null
        ? null
        : snapshotData['endDate'] is Timestamp
            ? (snapshotData['endDate'] as Timestamp).toDate()
            : snapshotData['endDate'] as DateTime?;
    _description = snapshotData['description'] ?? '';
    _orgUserRef = snapshotData['orgUserRef'];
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

Map<String, dynamic> createEventsRecordData({
  required String title,
  required String eventType,
  required String location,
  required int volunteersNeeded,
  DateTime? startDate,
  DateTime? endDate,
  required String description,
  DocumentReference? orgUserRef,
  String status = "open",
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'eventType': eventType,
      'location': location,
      'volunteersNeeded': volunteersNeeded,
      'startDate': startDate,
      'endDate': endDate,
      'description': description,
      'orgUserRef': orgUserRef,
      'status': status,
    }.withoutNulls,
  );
  return firestoreData;
}
