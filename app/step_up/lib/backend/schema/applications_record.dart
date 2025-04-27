import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:step_up/flutter_flow/flutter_flow_util.dart';
import '/backend/schema/util/firestore_util.dart';

// This class is used to work with event application in the database.
// It helps to get data from Firestore and also save data to Firestore.
// Model
class ApplicationsRecord {
  ApplicationsRecord._(
    this.reference,
    this.snapshotData,
  ) {
    _initializeFields();
  }

  // Reference to the Firestore document
  final DocumentReference reference;
  // The data is fetched from Firestore and stored in this map
  final Map<String, dynamic> snapshotData;

  // User who made the application
  DocumentReference? _volUserRef;
  // Shortcut to get the user reference
  DocumentReference? get orgUserRef => _volUserRef;

  // ID of the event
  String _eventId = '';
  String get eventId => _eventId;

  // Date when user applied for the event
  DateTime? _applicationDate;
  DateTime? get applicationDate => _applicationDate;

  // Status of the event (like 'pending', 'accepted', etc.)
  String _status = '';
  String get status => _status;

  // Fill in the above fields with data from Firestore
  void _initializeFields() {
    _volUserRef = snapshotData['user_id'] as DocumentReference?;
    _eventId = snapshotData['event_id'] ?? '';
    _applicationDate = snapshotData['application_date'] == null
        ? null
        : snapshotData['application_date'] is Timestamp
            ? (snapshotData['application_date'] as Timestamp).toDate()
            : snapshotData['application_date'] as DateTime?;
    _status = snapshotData['status'] ?? '';
  }

  // Get the event collection from Firestore
  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('applications');

  // Keep listening to a single event for real-time updates.
  static Stream<ApplicationsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((snap) => ApplicationsRecord.fromSnapshot(snap));

  // Get a single event once.
  static Future<ApplicationsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((snap) => ApplicationsRecord.fromSnapshot(snap));

  // Make an ApplicationsRecord from a Firestore data.
  static ApplicationsRecord fromSnapshot(DocumentSnapshot snapshot) {
    return ApplicationsRecord._(
      snapshot.reference,
      mapFromFirestore(snapshot.data() as Map<String, dynamic>),
    );
  }

  // Check if a user already applied to an event
  static Future<bool> hasUserApplied(
      DocumentReference currentUserRef, String eventId) async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('applications')
        .where('user_id', isEqualTo: currentUserRef)
        .where('event_id', isEqualTo: eventId)
        .get();
    return querySnapshot.docs.isNotEmpty;
  }

  @override
  String toString() =>
      'ApplicationsRecord(reference: ${reference.path}, data: $snapshotData)';
}

// Convert the data to a map that can be saved in Firestore
// This function is used to create a new event application record in Firestore
Map<String, dynamic> createApplicationsRecordData({
  required DocumentReference? userId,
  required String eventId,
  DateTime? applicationDate,
  required String status,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user_id': userId,
      'event_id': eventId,
      'application_date': applicationDate,
      'status': status,
    }.withoutNulls,
  );
  return firestoreData;
}

// This class helps you talk to Firestore about events.
// Helper
class ApplicationsRepository {
  final FirebaseFirestore _firestore;

  ApplicationsRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  // Check if a user already applied to an event
  Future<bool> hasUserApplied(
      DocumentReference? currentUserRef, String eventId) async {
    final querySnapshot = await _firestore
        .collection('applications')
        .where('user_id', isEqualTo: currentUserRef)
        .where('event_id', isEqualTo: eventId)
        .get();
    return querySnapshot.docs.isNotEmpty;
  }

  // Create a new event application in Firestore
  Future<void> createApplication({
    required DocumentReference<Object?>? currentUserRef,
    required String eventId,
    required DateTime applicationDate,
    required String status,
  }) async {
    final applicationData = createApplicationsRecordData(
      userId: currentUserRef,
      eventId: eventId,
      applicationDate: applicationDate,
      status: status,
    );
    await _firestore.collection('applications').add(applicationData);
  }
}
