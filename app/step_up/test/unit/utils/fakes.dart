// ignore_for_file: subtype_of_sealed_class

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mockito/mockito.dart';

// A simple fake DocumentReference.
// It doesn't really connect to Firestore.
class FakeDocumentReference extends Fake
    implements DocumentReference<Map<String, dynamic>> {}

// A fake DocumentSnapshot that returns Map data.
// Pretends we loaded data from Firestore,
class FakeSnapshot extends Fake
    implements DocumentSnapshot<Map<String, dynamic>> {
  FakeSnapshot(this._data);
  final Map<String, dynamic> _data;

  @override
  Map<String, dynamic>? data() => _data;

  @override
  DocumentReference<Map<String, dynamic>> get reference =>
      FakeDocumentReference();
}

// A fake DocumentReference that records what is updated.
// This is used to check what data are being saved.
class RecordingDocumentReference extends Fake
    implements DocumentReference<Map<String, dynamic>> {
  late Map<String, dynamic> lastUpdatedData;

  // Mimic the update() method of DocumentReference
  @override
  Future<void> update(Map<Object, Object?> data) async {
    lastUpdatedData = Map<String, dynamic>.from(data.cast());
  }
}
