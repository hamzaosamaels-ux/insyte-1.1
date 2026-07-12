import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LessonRecord extends FirestoreRecord {
  LessonRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "Lesson_Name" field.
  String? _lessonName;
  String get lessonName => _lessonName ?? '';
  bool hasLessonName() => _lessonName != null;

  // "Lesson_Content" field.
  String? _lessonContent;
  String get lessonContent => _lessonContent ?? '';
  bool hasLessonContent() => _lessonContent != null;

  // "File" field.
  List<String>? _file;
  List<String> get file => _file ?? const [];
  bool hasFile() => _file != null;

  // "Video" field.
  List<String>? _video;
  List<String> get video => _video ?? const [];
  bool hasVideo() => _video != null;

  // "post_Time" field.
  DateTime? _postTime;
  DateTime? get postTime => _postTime;
  bool hasPostTime() => _postTime != null;

  // "subject" field.
  String? _subject;
  String get subject => _subject ?? '';
  bool hasSubject() => _subject != null;

  // "Teacher" field.
  String? _teacher;
  String get teacher => _teacher ?? '';
  bool hasTeacher() => _teacher != null;

  // "Community" field.
  DocumentReference? _community;
  DocumentReference? get community => _community;
  bool hasCommunity() => _community != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _lessonName = snapshotData['Lesson_Name'] as String?;
    _lessonContent = snapshotData['Lesson_Content'] as String?;
    _file = getDataList(snapshotData['File']);
    _video = getDataList(snapshotData['Video']);
    _postTime = snapshotData['post_Time'] as DateTime?;
    _subject = snapshotData['subject'] as String?;
    _teacher = snapshotData['Teacher'] as String?;
    _community = snapshotData['Community'] as DocumentReference?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('Lesson')
          : FirebaseFirestore.instance.collectionGroup('Lesson');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('Lesson').doc(id);

  static Stream<LessonRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => LessonRecord.fromSnapshot(s));

  static Future<LessonRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => LessonRecord.fromSnapshot(s));

  static LessonRecord fromSnapshot(DocumentSnapshot snapshot) => LessonRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static LessonRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      LessonRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'LessonRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is LessonRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createLessonRecordData({
  String? lessonName,
  String? lessonContent,
  DateTime? postTime,
  String? subject,
  String? teacher,
  DocumentReference? community,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Lesson_Name': lessonName,
      'Lesson_Content': lessonContent,
      'post_Time': postTime,
      'subject': subject,
      'Teacher': teacher,
      'Community': community,
    }.withoutNulls,
  );

  return firestoreData;
}

class LessonRecordDocumentEquality implements Equality<LessonRecord> {
  const LessonRecordDocumentEquality();

  @override
  bool equals(LessonRecord? e1, LessonRecord? e2) {
    const listEquality = ListEquality();
    return e1?.lessonName == e2?.lessonName &&
        e1?.lessonContent == e2?.lessonContent &&
        listEquality.equals(e1?.file, e2?.file) &&
        listEquality.equals(e1?.video, e2?.video) &&
        e1?.postTime == e2?.postTime &&
        e1?.subject == e2?.subject &&
        e1?.teacher == e2?.teacher &&
        e1?.community == e2?.community;
  }

  @override
  int hash(LessonRecord? e) => const ListEquality().hash([
        e?.lessonName,
        e?.lessonContent,
        e?.file,
        e?.video,
        e?.postTime,
        e?.subject,
        e?.teacher,
        e?.community
      ]);

  @override
  bool isValidKey(Object? o) => o is LessonRecord;
}
