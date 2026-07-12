import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProgressRecord extends FirestoreRecord {
  ProgressRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "Student" field.
  DocumentReference? _student;
  DocumentReference? get student => _student;
  bool hasStudent() => _student != null;

  // "Community" field.
  DocumentReference? _community;
  DocumentReference? get community => _community;
  bool hasCommunity() => _community != null;

  // "StarsNum" field.
  int? _starsNum;
  int get starsNum => _starsNum ?? 0;
  bool hasStarsNum() => _starsNum != null;

  // "CompletedTasks" field — list of task DocumentReferences the student has completed.
  List<DocumentReference>? _completedTasks;
  List<DocumentReference> get completedTasks => _completedTasks ?? const [];
  bool hasCompletedTasks() => _completedTasks != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _student = snapshotData['Student'] as DocumentReference?;
    _community = snapshotData['Community'] as DocumentReference?;
    _starsNum = castToType<int>(snapshotData['StarsNum']);
    _completedTasks = getDataList(snapshotData['CompletedTasks']);
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('Progress')
          : FirebaseFirestore.instance.collectionGroup('Progress');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('Progress').doc(id);

  static Stream<ProgressRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProgressRecord.fromSnapshot(s));

  static Future<ProgressRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProgressRecord.fromSnapshot(s));

  static ProgressRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProgressRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProgressRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProgressRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProgressRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProgressRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProgressRecordData({
  DocumentReference? student,
  DocumentReference? community,
  int? starsNum,
  List<DocumentReference>? completedTasks,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Student': student,
      'Community': community,
      'StarsNum': starsNum,
      'CompletedTasks': completedTasks,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProgressRecordDocumentEquality implements Equality<ProgressRecord> {
  const ProgressRecordDocumentEquality();

  @override
  bool equals(ProgressRecord? e1, ProgressRecord? e2) {
    const listEquality = ListEquality();
    return e1?.student == e2?.student &&
        e1?.community == e2?.community &&
        e1?.starsNum == e2?.starsNum &&
        listEquality.equals(e1?.completedTasks, e2?.completedTasks);
  }

  @override
  int hash(ProgressRecord? e) => const ListEquality().hash(
      [e?.student, e?.community, e?.starsNum, e?.completedTasks]);

  @override
  bool isValidKey(Object? o) => o is ProgressRecord;
}
