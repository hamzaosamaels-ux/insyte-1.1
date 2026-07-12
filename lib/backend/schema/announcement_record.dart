import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AnnouncementRecord extends FirestoreRecord {
  AnnouncementRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "datekey" field.
  DateTime? _datekey;
  DateTime? get datekey => _datekey;
  bool hasDatekey() => _datekey != null;

  // "note" field.
  String? _note;
  String get note => _note ?? '';
  bool hasNote() => _note != null;

  // "Color" field.
  String? _color;
  String get color => _color ?? '';
  bool hasColor() => _color != null;

  // "Title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "Subject" field.
  String? _subject;
  String get subject => _subject ?? '';
  bool hasSubject() => _subject != null;

  // "Marker" field.
  DocumentReference? _marker;
  DocumentReference? get marker => _marker;
  bool hasMarker() => _marker != null;

  // "Viewableby" field.
  List<DocumentReference>? _viewableby;
  List<DocumentReference> get viewableby => _viewableby ?? const [];
  bool hasViewableby() => _viewableby != null;

  // "Community" field.
  DocumentReference? _community;
  DocumentReference? get community => _community;
  bool hasCommunity() => _community != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _datekey = snapshotData['datekey'] as DateTime?;
    _note = snapshotData['note'] as String?;
    _color = snapshotData['Color'] as String?;
    _title = snapshotData['Title'] as String?;
    _subject = snapshotData['Subject'] as String?;
    _marker = snapshotData['Marker'] as DocumentReference?;
    _viewableby = getDataList(snapshotData['Viewableby']);
    _community = snapshotData['Community'] as DocumentReference?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('Announcement')
          : FirebaseFirestore.instance.collectionGroup('Announcement');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('Announcement').doc(id);

  static Stream<AnnouncementRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AnnouncementRecord.fromSnapshot(s));

  static Future<AnnouncementRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AnnouncementRecord.fromSnapshot(s));

  static AnnouncementRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AnnouncementRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AnnouncementRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AnnouncementRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AnnouncementRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AnnouncementRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAnnouncementRecordData({
  DateTime? datekey,
  String? note,
  String? color,
  String? title,
  String? subject,
  DocumentReference? marker,
  DocumentReference? community,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'datekey': datekey,
      'note': note,
      'Color': color,
      'Title': title,
      'Subject': subject,
      'Marker': marker,
      'Community': community,
    }.withoutNulls,
  );

  return firestoreData;
}

class AnnouncementRecordDocumentEquality
    implements Equality<AnnouncementRecord> {
  const AnnouncementRecordDocumentEquality();

  @override
  bool equals(AnnouncementRecord? e1, AnnouncementRecord? e2) {
    const listEquality = ListEquality();
    return e1?.datekey == e2?.datekey &&
        e1?.note == e2?.note &&
        e1?.color == e2?.color &&
        e1?.title == e2?.title &&
        e1?.subject == e2?.subject &&
        e1?.marker == e2?.marker &&
        listEquality.equals(e1?.viewableby, e2?.viewableby) &&
        e1?.community == e2?.community;
  }

  @override
  int hash(AnnouncementRecord? e) => const ListEquality().hash([
        e?.datekey,
        e?.note,
        e?.color,
        e?.title,
        e?.subject,
        e?.marker,
        e?.viewableby,
        e?.community
      ]);

  @override
  bool isValidKey(Object? o) => o is AnnouncementRecord;
}
