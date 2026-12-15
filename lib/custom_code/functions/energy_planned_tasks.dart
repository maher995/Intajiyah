import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

List<TasksRecord> energyPlannedTasks(
  List<TasksRecord> tasks,
  int maxItems,
) {
  final now = DateTime.now();
  bool isToday(DateTime? d) {
    final l = d?.toLocal();
    return l != null &&
        l.year == now.year &&
        l.month == now.month &&
        l.day == now.day;
  }

  int priorityRank(TasksRecord t) {
    switch (t.priority?.name) {
      case 'highFocus':
        return 0;
      case 'mediumEffort':
        return 1;
      case 'lowEffort':
        return 2;
      default:
        return 3;
    }
  }

  int byDueThenPriority(TasksRecord a, TasksRecord b) {
    final da = a.dueDate, db = b.dueDate;
    if (da != null && db != null && da != db) return da.compareTo(db);
    return priorityRank(a).compareTo(priorityRank(b));
  }

  final live = tasks.where((t) => t.isDeleted != true).toList();
  final pending = live.where((t) => t.status != TaskStatus.completed).toList();
  final completed =
      live.where((t) => t.status == TaskStatus.completed).toList();

  final planned = pending.where((t) => isToday(t.aiPlannedFor)).toList();
  List<TasksRecord> result;

  if (planned.isEmpty) {
    // No plan yet (no energy logged, or AI failed): default behaviour.
    pending.sort(byDueThenPriority);
    result = pending;
  } else {
    final shown = planned.where((t) => t.aiDecision == 'show').toList()
      ..sort((a, b) => a.aiOrder.compareTo(b.aiOrder));
    // Tasks created after the plan was made stay visible until the next re-plan.
    final unplanned = pending.where((t) => !isToday(t.aiPlannedFor)).toList()
      ..sort(byDueThenPriority);
    result = [...shown, ...unplanned];
  }

  // Completed tasks only fill the remaining slots (keeps the old behaviour).
  completed.sort(byDueThenPriority);
  result = [...result, ...completed];
  return result.take(maxItems).toList();
}
