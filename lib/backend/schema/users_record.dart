import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "position" field.
  String? _position;
  String get position => _position ?? '';
  bool hasPosition() => _position != null;

  // "StarsNum" field.
  int? _starsNum;
  int get starsNum => _starsNum ?? 0;
  bool hasStarsNum() => _starsNum != null;

  // "xp" field.
  int? _xp;
  int get xp => _xp ?? 0;
  bool hasXp() => _xp != null;

  // "level" field.
  int? _level;
  int get level => _level ?? 1;
  bool hasLevel() => _level != null;

  // "rank" field.
  String? _rank;
  String get rank => _rank ?? 'Beginner';
  bool hasRank() => _rank != null;

  // "avatar_id" field.
  String? _avatarId;
  String get avatarId => _avatarId ?? '1';
  bool hasAvatarId() => _avatarId != null;

  // "Communities" field.
  List<DocumentReference>? _communities;
  List<DocumentReference> get communities => _communities ?? const [];
  bool hasCommunities() => _communities != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "currentcommunity" field.
  DocumentReference? _currentcommunity;
  DocumentReference? get currentcommunity => _currentcommunity;
  bool hasCurrentcommunity() => _currentcommunity != null;

  // "Teacher" field.
  bool? _teacher;
  bool get teacher => _teacher ?? false;
  bool hasTeacher() => _teacher != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _position = snapshotData['position'] as String?;
    _starsNum = castToType<int>(snapshotData['StarsNum']);
    _xp = castToType<int>(snapshotData['xp']);
    _level = castToType<int>(snapshotData['level']);
    _rank = snapshotData['rank'] as String?;
    _avatarId = snapshotData['avatar_id'] as String?;
    _communities = getDataList(snapshotData['Communities']);
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _currentcommunity = snapshotData['currentcommunity'] as DocumentReference?;
    _teacher = snapshotData['Teacher'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? position,
  int? starsNum,
  int? xp,
  int? level,
  String? rank,
  String? avatarId,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  DocumentReference? currentcommunity,
  bool? teacher,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'position': position,
      'StarsNum': starsNum,
      'xp': xp,
      'level': level,
      'rank': rank,
      'avatar_id': avatarId,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'currentcommunity': currentcommunity,
      'Teacher': teacher,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.position == e2?.position &&
        e1?.starsNum == e2?.starsNum &&
        e1?.xp == e2?.xp &&
        e1?.level == e2?.level &&
        e1?.rank == e2?.rank &&
        e1?.avatarId == e2?.avatarId &&
        listEquality.equals(e1?.communities, e2?.communities) &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.currentcommunity == e2?.currentcommunity &&
        e1?.teacher == e2?.teacher;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.position,
        e?.starsNum,
        e?.xp,
        e?.level,
        e?.rank,
        e?.avatarId,
        e?.communities,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.currentcommunity,
        e?.teacher
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
