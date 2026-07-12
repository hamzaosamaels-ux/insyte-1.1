import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TasksRecord extends FirestoreRecord {
  TasksRecord._(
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

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Tasks');

  static Stream<TasksRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TasksRecord.fromSnapshot(s));

  static Future<TasksRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TasksRecord.fromSnapshot(s));

  static TasksRecord fromSnapshot(DocumentSnapshot snapshot) => TasksRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TasksRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TasksRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TasksRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TasksRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTasksRecordData({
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

class TasksRecordDocumentEquality implements Equality<TasksRecord> {
  const TasksRecordDocumentEquality();

  @override
  bool equals(TasksRecord? e1, TasksRecord? e2) {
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
  int hash(TasksRecord? e) => const ListEquality().hash([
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
  bool isValidKey(Object? o) => o is TasksRecord;
}
