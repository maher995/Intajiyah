import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TasksRecord extends FirestoreRecord {
  TasksRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "user_id" field.
  String? _userId;
  String get userId => _userId ?? '';
  bool hasUserId() => _userId != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "due_date" field.
  DateTime? _dueDate;
  DateTime? get dueDate => _dueDate;
  bool hasDueDate() => _dueDate != null;

  // "completed_at" field.
  DateTime? _completedAt;
  DateTime? get completedAt => _completedAt;
  bool hasCompletedAt() => _completedAt != null;

  // "priority" field.
  TaskPriority? _priority;
  TaskPriority? get priority => _priority;
  bool hasPriority() => _priority != null;

  // "effort_level" field.
  EffortLevel? _effortLevel;
  EffortLevel? get effortLevel => _effortLevel;
  bool hasEffortLevel() => _effortLevel != null;

  // "category" field.
  TaskCategory? _category;
  TaskCategory? get category => _category;
  bool hasCategory() => _category != null;

  // "status" field.
  TaskStatus? _status;
  TaskStatus? get status => _status;
  bool hasStatus() => _status != null;

  // "is_deleted" field.
  bool? _isDeleted;
  bool get isDeleted => _isDeleted ?? false;
  bool hasIsDeleted() => _isDeleted != null;

  // "deleted_at" field.
  DateTime? _deletedAt;
  DateTime? get deletedAt => _deletedAt;
  bool hasDeletedAt() => _deletedAt != null;

  // "subtask_total" field.
  int? _subtaskTotal;
  int get subtaskTotal => _subtaskTotal ?? 0;
  bool hasSubtaskTotal() => _subtaskTotal != null;

  // "subtask_done" field.
  int? _subtaskDone;
  int get subtaskDone => _subtaskDone ?? 0;
  bool hasSubtaskDone() => _subtaskDone != null;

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

  // "ai_decision" field.
  String? _aiDecision;
  String get aiDecision => _aiDecision ?? '';
  bool hasAiDecision() => _aiDecision != null;

  // "ai_order" field.
  int? _aiOrder;
  int get aiOrder => _aiOrder ?? 0;
  bool hasAiOrder() => _aiOrder != null;

  // "ai_reason" field.
  String? _aiReason;
  String get aiReason => _aiReason ?? '';
  bool hasAiReason() => _aiReason != null;

  // "ai_planned_for" field.
  DateTime? _aiPlannedFor;
  DateTime? get aiPlannedFor => _aiPlannedFor;
  bool hasAiPlannedFor() => _aiPlannedFor != null;

  // "ai_suggested_time" field.
  DateTime? _aiSuggestedTime;
  DateTime? get aiSuggestedTime => _aiSuggestedTime;
  bool hasAiSuggestedTime() => _aiSuggestedTime != null;

  void _initializeFields() {
    _userId = snapshotData['user_id'] as String?;
    _title = snapshotData['title'] as String?;
    _dueDate = snapshotData['due_date'] as DateTime?;
    _completedAt = snapshotData['completed_at'] as DateTime?;
    _priority = snapshotData['priority'] is TaskPriority
        ? snapshotData['priority']
        : deserializeEnum<TaskPriority>(snapshotData['priority']);
    _effortLevel = snapshotData['effort_level'] is EffortLevel
        ? snapshotData['effort_level']
        : deserializeEnum<EffortLevel>(snapshotData['effort_level']);
    _category = snapshotData['category'] is TaskCategory
        ? snapshotData['category']
        : deserializeEnum<TaskCategory>(snapshotData['category']);
    _status = snapshotData['status'] is TaskStatus
        ? snapshotData['status']
        : deserializeEnum<TaskStatus>(snapshotData['status']);
    _isDeleted = snapshotData['is_deleted'] as bool?;
    _deletedAt = snapshotData['deleted_at'] as DateTime?;
    _subtaskTotal = castToType<int>(snapshotData['subtask_total']);
    _subtaskDone = castToType<int>(snapshotData['subtask_done']);
    _updatedAt = snapshotData['updated_at'] as DateTime?;
    _updatedByDevice = snapshotData['updated_by_device'] as String?;
    _version = castToType<int>(snapshotData['version']);
    _aiDecision = snapshotData['ai_decision'] as String?;
    _aiOrder = castToType<int>(snapshotData['ai_order']);
    _aiReason = snapshotData['ai_reason'] as String?;
    _aiPlannedFor = snapshotData['ai_planned_for'] as DateTime?;
    _aiSuggestedTime = snapshotData['ai_suggested_time'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('tasks');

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
      other is TasksRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createTasksRecordData({
  String? userId,
  String? title,
  DateTime? dueDate,
  DateTime? completedAt,
  TaskPriority? priority,
  EffortLevel? effortLevel,
  TaskCategory? category,
  TaskStatus? status,
  bool? isDeleted,
  DateTime? deletedAt,
  int? subtaskTotal,
  int? subtaskDone,
  DateTime? updatedAt,
  String? updatedByDevice,
  int? version,
  String? aiDecision,
  int? aiOrder,
  String? aiReason,
  DateTime? aiPlannedFor,
  DateTime? aiSuggestedTime,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'user_id': userId,
      'title': title,
      'due_date': dueDate,
      'completed_at': completedAt,
      'priority': priority,
      'effort_level': effortLevel,
      'category': category,
      'status': status,
      'is_deleted': isDeleted,
      'deleted_at': deletedAt,
      'subtask_total': subtaskTotal,
      'subtask_done': subtaskDone,
      'updated_at': updatedAt,
      'updated_by_device': updatedByDevice,
      'version': version,
      'ai_decision': aiDecision,
      'ai_order': aiOrder,
      'ai_reason': aiReason,
      'ai_planned_for': aiPlannedFor,
      'ai_suggested_time': aiSuggestedTime,
    }.withoutNulls,
  );

  return firestoreData;
}

class TasksRecordDocumentEquality implements Equality<TasksRecord> {
  const TasksRecordDocumentEquality();

  @override
  bool equals(TasksRecord? e1, TasksRecord? e2) {
    return e1?.userId == e2?.userId &&
        e1?.title == e2?.title &&
        e1?.dueDate == e2?.dueDate &&
        e1?.completedAt == e2?.completedAt &&
        e1?.priority == e2?.priority &&
        e1?.effortLevel == e2?.effortLevel &&
        e1?.category == e2?.category &&
        e1?.status == e2?.status &&
        e1?.isDeleted == e2?.isDeleted &&
        e1?.deletedAt == e2?.deletedAt &&
        e1?.subtaskTotal == e2?.subtaskTotal &&
        e1?.subtaskDone == e2?.subtaskDone &&
        e1?.updatedAt == e2?.updatedAt &&
        e1?.updatedByDevice == e2?.updatedByDevice &&
        e1?.version == e2?.version &&
        e1?.aiDecision == e2?.aiDecision &&
        e1?.aiOrder == e2?.aiOrder &&
        e1?.aiReason == e2?.aiReason &&
        e1?.aiPlannedFor == e2?.aiPlannedFor &&
        e1?.aiSuggestedTime == e2?.aiSuggestedTime;
  }

  @override
  int hash(TasksRecord? e) => const ListEquality().hash([
        e?.userId,
        e?.title,
        e?.dueDate,
        e?.completedAt,
        e?.priority,
        e?.effortLevel,
        e?.category,
        e?.status,
        e?.isDeleted,
        e?.deletedAt,
        e?.subtaskTotal,
        e?.subtaskDone,
        e?.updatedAt,
        e?.updatedByDevice,
        e?.version,
        e?.aiDecision,
        e?.aiOrder,
        e?.aiReason,
        e?.aiPlannedFor,
        e?.aiSuggestedTime
      ]);

  @override
  bool isValidKey(Object? o) => o is TasksRecord;
}
