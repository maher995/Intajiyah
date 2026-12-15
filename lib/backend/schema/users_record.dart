import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "profile_picture_url" field.
  String? _profilePictureUrl;
  String get profilePictureUrl => _profilePictureUrl ?? '';
  bool hasProfilePictureUrl() => _profilePictureUrl != null;

  // "goals" field.
  String? _goals;
  String get goals => _goals ?? '';
  bool hasGoals() => _goals != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "updated_at" field.
  DateTime? _updatedAt;
  DateTime? get updatedAt => _updatedAt;
  bool hasUpdatedAt() => _updatedAt != null;

  // "updated_by_device" field.
  String? _updatedByDevice;
  String get updatedByDevice => _updatedByDevice ?? '';
  bool hasUpdatedByDevice() => _updatedByDevice != null;

  // "version" field.
  int? _version;
  int get version => _version ?? 0;
  bool hasVersion() => _version != null;

  // "dailyFocusTime" field.
  double? _dailyFocusTime;
  double get dailyFocusTime => _dailyFocusTime ?? 0.0;
  bool hasDailyFocusTime() => _dailyFocusTime != null;

  // "tasksPerDay" field.
  int? _tasksPerDay;
  int get tasksPerDay => _tasksPerDay ?? 0;
  bool hasTasksPerDay() => _tasksPerDay != null;

  // "peakEnergyTime" field.
  String? _peakEnergyTime;
  String get peakEnergyTime => _peakEnergyTime ?? '';
  bool hasPeakEnergyTime() => _peakEnergyTime != null;

  // "pomodoroLength" field.
  int? _pomodoroLength;
  int get pomodoroLength => _pomodoroLength ?? 0;
  bool hasPomodoroLength() => _pomodoroLength != null;

  // "ai_energy" field.
  double? _aiEnergy;
  double get aiEnergy => _aiEnergy ?? 0.0;
  bool hasAiEnergy() => _aiEnergy != null;

  // "ai_energy_updated_at" field.
  DateTime? _aiEnergyUpdatedAt;
  DateTime? get aiEnergyUpdatedAt => _aiEnergyUpdatedAt;
  bool hasAiEnergyUpdatedAt() => _aiEnergyUpdatedAt != null;

  // "ai_summary" field.
  String? _aiSummary;
  String get aiSummary => _aiSummary ?? '';
  bool hasAiSummary() => _aiSummary != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _email = snapshotData['email'] as String?;
    _profilePictureUrl = snapshotData['profile_picture_url'] as String?;
    _goals = snapshotData['goals'] as String?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _uid = snapshotData['uid'] as String?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _updatedAt = snapshotData['updated_at'] as DateTime?;
    _updatedByDevice = snapshotData['updated_by_device'] as String?;
    _version = castToType<int>(snapshotData['version']);
    _dailyFocusTime = castToType<double>(snapshotData['dailyFocusTime']);
    _tasksPerDay = castToType<int>(snapshotData['tasksPerDay']);
    _peakEnergyTime = snapshotData['peakEnergyTime'] as String?;
    _pomodoroLength = castToType<int>(snapshotData['pomodoroLength']);
    _aiEnergy = castToType<double>(snapshotData['ai_energy']);
    _aiEnergyUpdatedAt = snapshotData['ai_energy_updated_at'] as DateTime?;
    _aiSummary = snapshotData['ai_summary'] as String?;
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
      other is UsersRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createUsersRecordData({
  String? name,
  String? email,
  String? profilePictureUrl,
  String? goals,
  DateTime? createdAt,
  String? displayName,
  String? photoUrl,
  DateTime? createdTime,
  String? uid,
  String? phoneNumber,
  DateTime? updatedAt,
  String? updatedByDevice,
  int? version,
  double? dailyFocusTime,
  int? tasksPerDay,
  String? peakEnergyTime,
  int? pomodoroLength,
  double? aiEnergy,
  DateTime? aiEnergyUpdatedAt,
  String? aiSummary,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'email': email,
      'profile_picture_url': profilePictureUrl,
      'goals': goals,
      'created_at': createdAt,
      'display_name': displayName,
      'photo_url': photoUrl,
      'created_time': createdTime,
      'uid': uid,
      'phone_number': phoneNumber,
      'updated_at': updatedAt,
      'updated_by_device': updatedByDevice,
      'version': version,
      'dailyFocusTime': dailyFocusTime,
      'tasksPerDay': tasksPerDay,
      'peakEnergyTime': peakEnergyTime,
      'pomodoroLength': pomodoroLength,
      'ai_energy': aiEnergy,
      'ai_energy_updated_at': aiEnergyUpdatedAt,
      'ai_summary': aiSummary,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    return e1?.name == e2?.name &&
        e1?.email == e2?.email &&
        e1?.profilePictureUrl == e2?.profilePictureUrl &&
        e1?.goals == e2?.goals &&
        e1?.createdAt == e2?.createdAt &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.createdTime == e2?.createdTime &&
        e1?.uid == e2?.uid &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.updatedAt == e2?.updatedAt &&
        e1?.updatedByDevice == e2?.updatedByDevice &&
        e1?.version == e2?.version &&
        e1?.dailyFocusTime == e2?.dailyFocusTime &&
        e1?.tasksPerDay == e2?.tasksPerDay &&
        e1?.peakEnergyTime == e2?.peakEnergyTime &&
        e1?.pomodoroLength == e2?.pomodoroLength &&
        e1?.aiEnergy == e2?.aiEnergy &&
        e1?.aiEnergyUpdatedAt == e2?.aiEnergyUpdatedAt &&
        e1?.aiSummary == e2?.aiSummary;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.name,
        e?.email,
        e?.profilePictureUrl,
        e?.goals,
        e?.createdAt,
        e?.displayName,
        e?.photoUrl,
        e?.createdTime,
        e?.uid,
        e?.phoneNumber,
        e?.updatedAt,
        e?.updatedByDevice,
        e?.version,
        e?.dailyFocusTime,
        e?.tasksPerDay,
        e?.peakEnergyTime,
        e?.pomodoroLength,
        e?.aiEnergy,
        e?.aiEnergyUpdatedAt,
        e?.aiSummary
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
