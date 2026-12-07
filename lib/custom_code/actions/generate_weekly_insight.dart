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

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';

Future<String> generateWeeklyInsight() async {
  const noData =
      'Not enough weekly data yet. Keep logging your energy, mood, tasks, and habits to unlock personalized insights.';

  try {
    // 1. Current user
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return 'Please sign in to see your weekly insight.';
    }

    final uid = user.uid;

    // 2. Last 7 calendar days, including today
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final start = today.subtract(const Duration(days: 6));
    final end = today.add(const Duration(days: 1));

    DateTime? readDate(dynamic value) {
      if (value is Timestamp) {
        return value.toDate().toLocal();
      }

      if (value is DateTime) {
        return value.toLocal();
      }

      if (value is String) {
        return DateTime.tryParse(value)?.toLocal();
      }

      return null;
    }

    bool inWeek(DateTime? date) {
      return date != null && !date.isBefore(start) && date.isBefore(end);
    }

    String dayKey(DateTime date) {
      return '${date.year}-${date.month}-${date.day}';
    }

    String dayLabel(DateTime date) {
      const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

      return '${names[date.weekday - 1]} '
          '${date.month}/${date.day}';
    }

    // 3. Normalize percentages
    double? readPercent(
      dynamic value, {
      bool scaleFive = false,
    }) {
      if (value is String) {
        value = double.tryParse(value);
      }

      if (value is! num) {
        return null;
      }

      final number = value.toDouble();

      if (number < 0) {
        return null;
      }

      if (number > 0 && number < 1) {
        return number * 100;
      }

      if (scaleFive && number <= 5) {
        return number * 20;
      }

      if (number == 1 && !scaleFive) {
        return 100;
      }

      if (number <= 100) {
        return number;
      }

      return null;
    }

    // 4. Load user data
    final results = await Future.wait([
      FirebaseFirestore.instance
          .collection('energy_logs')
          .where('user_id', isEqualTo: uid)
          .where('log_date', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where('log_date', isLessThan: Timestamp.fromDate(end))
          .get(),
      FirebaseFirestore.instance
          .collection('mood_logs')
          .where('user_id', isEqualTo: uid)
          .where('log_date', isGreaterThanOrEqualTo: Timestamp.fromDate(start))
          .where('log_date', isLessThan: Timestamp.fromDate(end))
          .get(),
    ]);

    final energySnapshot = results[0];
    final moodSnapshot = results[1];

    // Optional data sources
    final taskSummaries = <String>[];
    final habitSummaries = <String>[];

    // 5. Energy data grouped by day
    final energyByDay = <String, List<double>>{};

    for (final doc in energySnapshot.docs) {
      final data = doc.data();

      final date = readDate(
        data['log_date'] ?? data['created_at'] ?? data['timestamp'],
      );

      if (!inWeek(date)) {
        continue;
      }

      final energy = data['energy_level_value'] != null
          ? readPercent(data['energy_level_value'])
          : readPercent(
              data['energy_level'],
              scaleFive: true,
            );

      if (energy == null) {
        continue;
      }

      energyByDay.putIfAbsent(dayKey(date!), () => []).add(energy);
    }

    // 6. Mood data grouped by day
    final moodByDay = <String, List<double>>{};
    final moodLabels = <String>{};

    for (final doc in moodSnapshot.docs) {
      final data = doc.data();

      final date = readDate(
        data['log_date'] ?? data['created_at'] ?? data['timestamp'],
      );

      if (!inWeek(date)) {
        continue;
      }

      final mood = data['mood_level'] != null
          ? readPercent(data['mood_level'])
          : readPercent(
              data['mood_score'],
              scaleFive: true,
            );

      if (mood != null) {
        moodByDay.putIfAbsent(dayKey(date!), () => []).add(mood);
      }

      final label = (data['mood_label'] ?? data['mood'])?.toString().trim();

      if (label != null && label.isNotEmpty) {
        moodLabels.add(label);
      }
    }

    // 7. Daily averages
    double average(List<double> values) {
      return values.reduce((a, b) => a + b) / values.length;
    }

    String dailySummary(
      Map<String, List<double>> values,
    ) {
      final entries = <String>[];

      for (var i = 0; i < 7; i++) {
        final date = start.add(Duration(days: i));
        final dailyValues = values[dayKey(date)];

        if (dailyValues == null || dailyValues.isEmpty) {
          continue;
        }

        entries.add(
          '${dayLabel(date)}: '
          '${average(dailyValues).round()}%',
        );
      }

      return entries.isEmpty ? 'No recorded data' : entries.join(', ');
    }

    // 8. Task activity
    try {
      final tasks = await FirebaseFirestore.instance
          .collection('tasks')
          .where('user_id', isEqualTo: uid)
          .get();

      bool isCompleted(Map<String, dynamic> data) {
        if (data['completed'] == true ||
            data['is_completed'] == true ||
            data['isCompleted'] == true ||
            data['done'] == true) {
          return true;
        }

        final status = (data['status'] ?? data['task_status'] ?? '')
            .toString()
            .toLowerCase()
            .trim();

        return [
          'completed',
          'complete',
          'done',
          'finished',
        ].contains(status);
      }

      var dueThisWeek = 0;
      var completedDueTasks = 0;
      var completedThisWeek = 0;

      for (final doc in tasks.docs) {
        final data = doc.data();

        final dueDate = readDate(data['due_date']);

        final completedDate = readDate(
          data['completed_at'] ??
              data['completed_date'] ??
              data['date_completed'],
        );

        final done = isCompleted(data);

        if (inWeek(dueDate)) {
          dueThisWeek++;

          if (done) {
            completedDueTasks++;
          }
        }

        if (done && inWeek(completedDate)) {
          completedThisWeek++;
        }
      }

      if (dueThisWeek > 0) {
        taskSummaries.add(
          '$completedDueTasks of $dueThisWeek '
          'tasks due this week are marked completed.',
        );
      }

      if (completedThisWeek > 0) {
        taskSummaries.add(
          '$completedThisWeek tasks have '
          'completion dates within this week.',
        );
      }
    } catch (error) {
      debugPrint('Weekly tasks error: $error');
    }

    // 9. Habit completion logs
    try {
      final habits = await FirebaseFirestore.instance
          .collection('habits')
          .where('user_id', isEqualTo: uid)
          .get();

      final habitResults = await Future.wait(
        habits.docs.take(20).map((habit) async {
          try {
            final habitData = habit.data();
            final name = (habitData['name'] ?? 'Habit').toString();

            final logs = await habit.reference.collection('habit_logs').get();

            final completedDays = <String>{};

            for (final log in logs.docs) {
              final data = log.data();

              if (data['user_id'] != null && data['user_id'] != uid) {
                continue;
              }

              final date = readDate(
                data['log_date'] ?? data['created_at'],
              );

              if (!inWeek(date)) {
                continue;
              }

              if (data['completed'] == true) {
                completedDays.add(dayKey(date!));
              }
            }

            if (completedDays.isNotEmpty) {
              return '$name: completed on '
                  '${completedDays.length} day(s).';
            }

            return null;
          } catch (error) {
            debugPrint('Habit logs error: $error');
            return null;
          }
        }),
      );

      habitSummaries.addAll(habitResults.whereType<String>());
    } catch (error) {
      debugPrint('Weekly habits error: $error');
    }

    // 10. Check available data
    if (energyByDay.isEmpty &&
        moodByDay.isEmpty &&
        moodLabels.isEmpty &&
        taskSummaries.isEmpty &&
        habitSummaries.isEmpty) {
      return noData;
    }

    // 11. Build weekly summary
    final observedDays = <String>{
      ...energyByDay.keys,
      ...moodByDay.keys,
    };

    final summary = '''
Period: ${start.year}-${start.month}-${start.day}
through ${today.year}-${today.month}-${today.day}.

Days with energy or numeric mood data:
${observedDays.length} out of 7.

ENERGY:
${dailySummary(energyByDay)}

MOOD:
${dailySummary(moodByDay)}

Recorded mood labels:
${moodLabels.isEmpty ? 'None' : moodLabels.join(', ')}

TASKS:
${taskSummaries.isEmpty ? 'No dated task completion data available.' : taskSummaries.join(' ')}

HABITS:
${habitSummaries.isEmpty ? 'No recorded habit completions available.' : habitSummaries.join(' ')}
''';

    // 12. Gemini prompt
    final prompt = '''
You are the AI productivity assistant for Intajiyah.

Generate a short Weekly Insight for the Analytics page.

Analyze ONLY the following recorded data
from the last 7 days:

$summary

IMPORTANT RULES:

1. Write in natural, friendly English.
2. Maximum 55 words total.
3. The first line must contain ONE useful
   insight about the user's week.
4. The second line must contain ONE practical tip.
5. Format exactly like this:

Your weekly insight sentence.

💡 Tip: Your practical recommendation.

6. Do not include headings.
7. Do not write "Weekly Insight:".
8. Do not use Markdown, bold, or bullet points.
9. Do not invent completed tasks, habit streaks,
   productivity scores, or missing data.
10. Only compare weekdays when enough
    dated records exist to support the comparison.
11. If data covers only one or two days,
    clearly acknowledge that patterns are limited.
12. Missing logs do not mean zero productivity.
13. Do not claim a user's most productive day
    unless the data supports that conclusion.
14. Base your tip on the actual recorded data.
15. Keep the wording compact for a mobile card.

Return ONLY the two requested lines.
''';

    // 13. Call existing Gemini Cloud Function
    final callable = FirebaseFunctions.instance.httpsCallable(
      'askGemini',
      options: HttpsCallableOptions(
        timeout: const Duration(seconds: 35),
      ),
    );

    final response = await callable.call(
      <String, dynamic>{
        'context': 'You are generating the Weekly Insight '
            'for the Intajiyah Analytics screen. '
            'Use only the provided recorded data. '
            'Do not invent trends or achievements.',
        'contents': [
          {
            'role': 'user',
            'parts': [
              {
                'text': prompt,
              }
            ],
          }
        ],
      },
    );

    // 14. Extract response
    final result = response.data;

    if (result is! Map) {
      return 'Could not generate your weekly insight. Please try again.';
    }

    final raw = result['text']?.toString().trim() ?? '';

    if (raw.isEmpty) {
      return 'Could not generate your weekly insight. Please try again.';
    }

    // 15. Clean formatting
    var cleanInsight = raw
        .replaceAll(
          RegExp(
            r'^\s*[-*•]\s*',
            multiLine: true,
          ),
          '',
        )
        .replaceAll(
          RegExp(
            r'^\s*(Weekly Insight|Insight)\s*:\s*',
            caseSensitive: false,
            multiLine: true,
          ),
          '',
        )
        .replaceAll(
          RegExp(r'[*_`#]+'),
          '',
        )
        .replaceAll(
          RegExp(r'\n{3,}'),
          '\n\n',
        )
        .trim();

    // 16. Limit text length for mobile UI
    if (cleanInsight.length > 400) {
      final partial = cleanInsight.substring(0, 397);
      final lastSpace = partial.lastIndexOf(' ');

      cleanInsight = '${partial.substring(
        0,
        lastSpace > 250 ? lastSpace : partial.length,
      )}...';
    }

    return cleanInsight.isNotEmpty ? cleanInsight : noData;
  } catch (error) {
    debugPrint('Weekly Insight Error: $error');

    return 'Could not generate your weekly insight right now. Please try again.';
  }
}
