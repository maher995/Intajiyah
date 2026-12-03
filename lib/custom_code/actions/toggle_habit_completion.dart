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

Future<String> toggleHabitCompletion(
  String habitId,
  String userId,
  DateTime completedAt,
) async {
  final firestore = FirebaseFirestore.instance;
  final habitRef = firestore.collection('habits').doc(habitId);
  final streakRef = firestore.collection('streaks').doc(habitId);
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  String dayKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  final todayLogRef = habitRef.collection('habit_logs').doc(dayKey(today));

  try {
    final habitSnapshot = await habitRef.get();
    final habitData = habitSnapshot.data() ?? <String, dynamic>{};
    final selectedDays = List<String>.from(
      (habitData['selected_days'] as List?) ?? const [],
    );
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    bool scheduled(DateTime date) =>
        selectedDays.contains(weekdays[date.weekday - 1]);

    if (!scheduled(today)) return 'not_scheduled';

    final logCutoff = today.subtract(const Duration(days: 400));
    final recentLogs = await habitRef
        .collection('habit_logs')
        .where('user_id', isEqualTo: userId)
        .where('log_date',
            isGreaterThanOrEqualTo: Timestamp.fromDate(logCutoff))
        .where('log_date', isLessThanOrEqualTo: Timestamp.fromDate(today))
        .get();
    final completedKeys = <String>{
      for (final document in recentLogs.docs)
        if (document.data()['completed'] == true) document.id,
    };

    final result = await firestore.runTransaction<String>((transaction) async {
      final logSnapshot = await transaction.get(todayLogRef);
      final streakSnapshot = await transaction.get(streakRef);
      final wasCompleted =
          logSnapshot.exists && logSnapshot.data()?['completed'] == true;
      final isCompleted = !wasCompleted;
      final streakData = streakSnapshot.data() ?? <String, dynamic>{};
      final previousBest = (streakData['longest_count'] as num?)?.toInt() ?? 0;

      if (isCompleted) {
        completedKeys.add(dayKey(today));
        transaction.set(todayLogRef, {
          'user_id': userId,
          'log_date': today,
          'completed': true,
        });
        transaction.update(habitRef, {'completion_date': today});
      } else {
        completedKeys.remove(dayKey(today));
        transaction.set(todayLogRef, {
          'user_id': userId,
          'log_date': today,
          'completed': false,
        });
        transaction.update(habitRef, {'completion_date': FieldValue.delete()});
      }

      var currentCount = 0;
      var cursor = today;
      if (!isCompleted) {
        cursor = cursor.subtract(const Duration(days: 1));
      }
      final earliest = today.subtract(const Duration(days: 400));
      while (!cursor.isBefore(earliest)) {
        if (scheduled(cursor)) {
          if (!completedKeys.contains(dayKey(cursor))) break;
          currentCount++;
        }
        cursor = cursor.subtract(const Duration(days: 1));
      }

      final bestCount =
          currentCount > previousBest ? currentCount : previousBest;
      final rewardLevel = currentCount >= 30
          ? 'Master'
          : currentCount >= 14
              ? 'Gold'
              : currentCount >= 7
                  ? 'Silver'
                  : currentCount >= 3
                      ? 'Bronze'
                      : 'None';
      transaction.set(streakRef, {
        'user_id': userId,
        'habit_id': habitId,
        'habit_ref': habitRef,
        'current_count': currentCount,
        'longest_count': bestCount,
        'last_updated': today,
        'reward_level': rewardLevel,
      });

      if (isCompleted && previousBest < currentCount) {
        for (final milestone in [3, 7, 14, 30]) {
          if (currentCount == milestone && previousBest < milestone) {
            return 'milestone:$milestone';
          }
        }
      }
      return '';
    });
    return result;
  } catch (error, stackTrace) {
    print('[toggleHabitCompletion] failed for $habitId: $error');
    print(stackTrace);
    return 'error';
  }
}
