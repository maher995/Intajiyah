// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';

Future<List<String>> getWeekCompletedDays(
  String habitId,
  String userId,
) async {
  try {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final daysSinceSunday = today.weekday % DateTime.daysPerWeek;
    final weekStart = today.subtract(Duration(days: daysSinceSunday));
    final weekEnd = weekStart.add(const Duration(days: 7));

    final logs = await FirebaseFirestore.instance
        .collection('habits')
        .doc(habitId)
        .collection('habit_logs')
        .where('user_id', isEqualTo: userId)
        .where('log_date',
            isGreaterThanOrEqualTo: Timestamp.fromDate(weekStart))
        .where('log_date', isLessThan: Timestamp.fromDate(weekEnd))
        .get();

    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final completedDays = <String>{};
    for (final log in logs.docs) {
      final data = log.data();
      if (data['completed'] != true) continue;

      final logDateValue = data['log_date'];
      final logDate = logDateValue is Timestamp
          ? logDateValue.toDate()
          : logDateValue as DateTime;
      final abbreviation = weekdays[logDate.weekday - 1];
      completedDays.add(abbreviation);
    }

    return completedDays.toList();
  } catch (error) {
    print('[getWeekCompletedDays] failed for $habitId: $error');
    return <String>[];
  }
}
