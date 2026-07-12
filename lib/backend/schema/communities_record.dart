import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CommunitiesRecord extends FirestoreRecord {
  CommunitiesRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "Name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "ID" field.
  String? _id;
  String get id => _id ?? '';
  bool hasId() => _id != null;

  // "Members" field.
  List<DocumentReference>? _members;
  List<DocumentReference> get members => _members ?? const [];
  bool hasMembers() => _members != null;

  // "Cooperators" field.
  List<DocumentReference>? _cooperators;
  List<DocumentReference> get cooperators => _cooperators ?? const [];
  bool hasCooperators() => _cooperators != null;

  // "Announcements" field.
  List<DocumentReference>? _announcements;
  List<DocumentReference> get announcements => _announcements ?? const [];
  bool hasAnnouncements() => _announcements != null;

  // "Tasks" field.
  List<DocumentReference>? _tasks;
  List<DocumentReference> get tasks => _tasks ?? const [];
  bool hasTasks() => _tasks != null;

  // "Lessons" field.
  List<DocumentReference>? _lessons;
  List<DocumentReference> get lessons => _lessons ?? const [];
  bool hasLessons() => _lessons != null;

  void _initializeFields() {
    _name = snapshotData['Name'] as String?;
    _id = snapshotData['ID'] as String?;
    _members = getDataList(snapshotData['Members']);
    _cooperators = getDataList(snapshotData['Cooperators']);
    _announcements = getDataList(snapshotData['Announcements']);
    _tasks = getDataList(snapshotData['Tasks']);
    _lessons = getDataList(snapshotData['Lessons']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Communities');

  static Stream<CommunitiesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CommunitiesRecord.fromSnapshot(s));

  static Future<CommunitiesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CommunitiesRecord.fromSnapshot(s));

  static CommunitiesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CommunitiesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CommunitiesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CommunitiesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CommunitiesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CommunitiesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCommunitiesRecordData({
  String? name,
  String? id,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Name': name,
      'ID': id,
    }.withoutNulls,
  );

  return firestoreData;
}

class CommunitiesRecordDocumentEquality implements Equality<CommunitiesRecord> {
  const CommunitiesRecordDocumentEquality();

  @override
  bool equals(CommunitiesRecord? e1, CommunitiesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.id == e2?.id &&
        listEquality.equals(e1?.members, e2?.members) &&
        listEquality.equals(e1?.cooperators, e2?.cooperators) &&
        listEquality.equals(e1?.announcements, e2?.announcements) &&
        listEquality.equals(e1?.tasks, e2?.tasks) &&
        listEquality.equals(e1?.lessons, e2?.lessons);
  }

  @override
  int hash(CommunitiesRecord? e) => const ListEquality().hash([
        e?.name,
        e?.id,
        e?.members,
        e?.cooperators,
        e?.announcements,
        e?.tasks,
        e?.lessons
      ]);

  @override
  bool isValidKey(Object? o) => o is CommunitiesRecord;
}
