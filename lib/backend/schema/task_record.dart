import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TaskRecord extends FirestoreRecord {
  TaskRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "Task_Name" field.
  String? _taskName;
  String get taskName => _taskName ?? '';
  bool hasTaskName() => _taskName != null;

  // "Task_Content" field.
  String? _taskContent;
  String get taskContent => _taskContent ?? '';
  bool hasTaskContent() => _taskContent != null;

  // "Due_Date" field.
  DateTime? _dueDate;
  DateTime? get dueDate => _dueDate;
  bool hasDueDate() => _dueDate != null;

  // "Subject" field.
  String? _subject;
  String get subject => _subject ?? '';
  bool hasSubject() => _subject != null;

  // "Teacher" field.
  String? _teacher;
  String get teacher => _teacher ?? '';
  bool hasTeacher() => _teacher != null;

  // "Post_Time" field.
  DateTime? _postTime;
  DateTime? get postTime => _postTime;
  bool hasPostTime() => _postTime != null;

  // "Task_ID" field.
  String? _taskID;
  String get taskID => _taskID ?? '';
  bool hasTaskID() => _taskID != null;

  // "File" field.
  List<String>? _file;
  List<String> get file => _file ?? const [];
  bool hasFile() => _file != null;

  // "Community" field.
  DocumentReference? _community;
  DocumentReference? get community => _community;
  bool hasCommunity() => _community != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _taskName = snapshotData['Task_Name'] as String?;
    _taskContent = snapshotData['Task_Content'] as String?;
    _dueDate = snapshotData['Due_Date'] as DateTime?;
    _subject = snapshotData['Subject'] as String?;
    _teacher = snapshotData['Teacher'] as String?;
    _postTime = snapshotData['Post_Time'] as DateTime?;
    _taskID = snapshotData['Task_ID'] as String?;
    _file = getDataList(snapshotData['File']);
    _community = snapshotData['Community'] as DocumentReference?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('Task')
          : FirebaseFirestore.instance.collectionGroup('Task');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('Task').doc(id);

  static Stream<TaskRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TaskRecord.fromSnapshot(s));

  static Future<TaskRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TaskRecord.fromSnapshot(s));

  static TaskRecord fromSnapshot(DocumentSnapshot snapshot) => TaskRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TaskRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TaskRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TaskRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TaskRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTaskRecordData({
  String? taskName,
  String? taskContent,
  DateTime? dueDate,
  String? subject,
  String? teacher,
  DateTime? postTime,
  String? taskID,
  DocumentReference? community,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Task_Name': taskName,
      'Task_Content': taskContent,
      'Due_Date': dueDate,
      'Subject': subject,
      'Teacher': teacher,
      'Post_Time': postTime,
      'Task_ID': taskID,
      'Community': community,
    }.withoutNulls,
  );

  return firestoreData;
}

class TaskRecordDocumentEquality implements Equality<TaskRecord> {
  const TaskRecordDocumentEquality();

  @override
  bool equals(TaskRecord? e1, TaskRecord? e2) {
    const listEquality = ListEquality();
    return e1?.taskName == e2?.taskName &&
        e1?.taskContent == e2?.taskContent &&
        e1?.dueDate == e2?.dueDate &&
        e1?.subject == e2?.subject &&
        e1?.teacher == e2?.teacher &&
        e1?.postTime == e2?.postTime &&
        e1?.taskID == e2?.taskID &&
        listEquality.equals(e1?.file, e2?.file) &&
        e1?.community == e2?.community;
  }

  @override
  int hash(TaskRecord? e) => const ListEquality().hash([
        e?.taskName,
        e?.taskContent,
        e?.dueDate,
        e?.subject,
        e?.teacher,
        e?.postTime,
        e?.taskID,
        e?.file,
        e?.community
      ]);

  @override
  bool isValidKey(Object? o) => o is TaskRecord;
}
