// ignore_for_file: subtype_of_sealed_class, invalid_override

import 'package:flutter_test/flutter_test.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:step_up/backend/schema/applications_record.dart';
import 'utils/fakes.dart';

// Fake document that simulates one event
class StubQueryDoc implements QueryDocumentSnapshot<Map<String, dynamic>> {
  final Map<String, dynamic> _data;
  StubQueryDoc(this._data);

  @override
  Map<String, dynamic> data() => _data;

  @override
  DocumentReference<Map<String, dynamic>> get reference =>
      FakeDocumentReference();

  // Unused members:
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// A fake QuerySnapshot that contains a list of fake documents
// and simulates the behavior of a Firestore QuerySnapshot.
class StubQuerySnapshot implements QuerySnapshot<Map<String, dynamic>> {
  @override
  final List<QueryDocumentSnapshot<Map<String, dynamic>>> docs;
  StubQuerySnapshot(this.docs);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// A fake CollectionReference + Query.
// Pretends to allow querying and returns fake snapshot data.
class StubCollectionRef
    implements
        CollectionReference<Map<String, dynamic>>,
        Query<Map<String, dynamic>> {
  final List<QueryDocumentSnapshot<Map<String, dynamic>>> _docs;
  StubCollectionRef(this._docs);

  // Match the full signature of Query.where
  @override
  Query<Map<String, dynamic>> where(
    Object field, {
    Object? isEqualTo,
    Object? isNotEqualTo,
    Object? isLessThan,
    Object? isLessThanOrEqualTo,
    Object? isGreaterThan,
    Object? isGreaterThanOrEqualTo,
    Object? arrayContains,
    Iterable<Object?>? arrayContainsAny,
    Iterable<Object?>? whereIn,
    Iterable<Object?>? whereNotIn,
    bool? isNull,
  }) {
    return this;
  }

  // Match the full signature of Query.get
  @override
  Future<QuerySnapshot<Map<String, dynamic>>> get([GetOptions? options]) async {
    return StubQuerySnapshot(_docs);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// A fake Firestore that gives you a fake collection
class StubFirestore implements FirebaseFirestore {
  final StubCollectionRef _stub;
  StubFirestore(this._stub);

  @override
  CollectionReference<Map<String, dynamic>> collection(String path) => _stub;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('ApplicationsRepository.hasUserApplied', () {
    late ApplicationsRepository repoWith;
    late ApplicationsRepository repoWithout;

    setUp(() {
      // Fake collection with one document (should return true)
      final stubWith = StubCollectionRef([
        StubQueryDoc({'foo': 'bar'}), // one document -> should return true
      ]);
      repoWith = ApplicationsRepository(firestore: StubFirestore(stubWith));

      // Fake collection with no documents (should return false)
      final stubWithout = StubCollectionRef([]);
      repoWithout =
          ApplicationsRepository(firestore: StubFirestore(stubWithout));
    });

    test('returns true when at least one document exists', () async {
      final ok = await repoWith.hasUserApplied(
        FakeDocumentReference(),
        'evt1',
      );
      expect(ok, isTrue);
    });

    test('returns false when no document exists', () async {
      final ok = await repoWithout.hasUserApplied(
        FakeDocumentReference(),
        'evt1',
      );
      expect(ok, isFalse);
    });
  });
}
