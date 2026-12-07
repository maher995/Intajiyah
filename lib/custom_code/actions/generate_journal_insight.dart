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

Future<String> generateJournalInsight() async {
  const noData =
      'Not enough data yet. Log your energy and mood to get a personalized insight.';

  try {
    // 1. Get current user
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return 'Please sign in to see your insight.';
    }

    final uid = user.uid;
    final now = DateTime.now();

    // 2. Convert Firestore dates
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

    // 3. Check if a record belongs to today
    bool isToday(DateTime? date) {
      return date != null &&
          date.year == now.year &&
          date.month == now.month &&
          date.day == now.day;
    }

    // 4. Convert energy and mood to percentages
    double? readPercent(
      dynamic value, {
      bool isMoodScore = false,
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

      if (number <= 1) {
        return number * 100;
      }

      if (isMoodScore && number <= 5) {
        return number * 20;
      }

      if (number <= 100) {
        return number;
      }

      return null;
    }

    // 5. Load energy and mood logs
    final todayStart = DateTime(now.year, now.month, now.day);

    final tomorrowStart = DateTime(now.year, now.month, now.day + 1);

    final results = await Future.wait([
      FirebaseFirestore.instance
          .collection('energy_logs')
          .where('user_id', isEqualTo: uid)
          .where('log_date',
              isGreaterThanOrEqualTo: Timestamp.fromDate(todayStart))
          .where('log_date', isLessThan: Timestamp.fromDate(tomorrowStart))
          .get(),
      FirebaseFirestore.instance
          .collection('mood_logs')
          .where('user_id', isEqualTo: uid)
          .where('log_date',
              isGreaterThanOrEqualTo: Timestamp.fromDate(todayStart))
          .where('log_date', isLessThan: Timestamp.fromDate(tomorrowStart))
          .get(),
    ]);

    final energyValues = <double>[];
    final moodValues = <double>[];
    final moodLabels = <String>{};

    // 6. Collect today's data only
    for (final snapshot in results) {
      for (final doc in snapshot.docs) {
        final data = doc.data();

        final date = readDate(
          data['log_date'] ?? data['created_at'] ?? data['timestamp'],
        );

        if (!isToday(date)) {
          continue;
        }

        // Energy
        final energy = readPercent(
          data['energy_level_value'] ?? data['energy_level'],
        );

        if (energy != null) {
          energyValues.add(energy);
        }

        // Mood
        final mood = data['mood_level'] != null
            ? readPercent(data['mood_level'])
            : readPercent(
                data['mood_score'],
                isMoodScore: true,
              );

        if (mood != null) {
          moodValues.add(mood);
        }

        // Optional mood label
        final label = (data['mood_label'] ?? data['mood'])?.toString().trim();

        if (label != null && label.isNotEmpty) {
          moodLabels.add(label);
        }
      }
    }

    // 7. Handle missing data
    if (energyValues.isEmpty && moodValues.isEmpty && moodLabels.isEmpty) {
      return noData;
    }

    // 8. Calculate averages
    double average(List<double> values) {
      return values.reduce((a, b) => a + b) / values.length;
    }

    final summary = <String>[
      if (energyValues.isNotEmpty)
        'Energy today: ${average(energyValues).round()}% '
            '(${energyValues.length} log(s)).',
      if (moodValues.isNotEmpty)
        'Mood today: ${average(moodValues).round()}% '
            '(${moodValues.length} log(s)).',
      if (moodLabels.isNotEmpty)
        'Mood label(s): ${moodLabels.take(3).join(', ')}.',
    ].join(' ');

    // 9. Prompt for a short Figma-style insight
    final prompt = '''
Write the short Insight card for the Journal & Energy screen.

Use ONLY the user's data recorded TODAY:

$summary

Rules:
- Write one or two short, natural English sentences.
- Maximum 35 words total.
- Give one useful, practical suggestion based on the data.
- Start directly with the insight.
- Do not write "Insight:", "Recommendation:", or "Tip:".
- No headings.
- No bullet points.
- No bold text.
- No Markdown.
- No emojis.
- Do not discuss weekly trends or previous days.
- Do not invent patterns, causes, or specific times.
- If data is limited, use what is available.
- Keep the response friendly, clear, and concise.
''';

    // 10. Connect to existing Gemini Cloud Function
    final callable = FirebaseFunctions.instance.httpsCallable(
      'askGemini',
      options: HttpsCallableOptions(
        timeout: const Duration(seconds: 35),
      ),
    );

    final response = await callable.call(
      <String, dynamic>{
        'context': 'Generate a single compact, plain-text '
            'Journal insight for TODAY only. '
            'Do not use Markdown or bullet points. '
            'Recorded data: $summary',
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

    // 11. Extract Gemini response
    final result = response.data;

    if (result is! Map) {
      return 'Could not generate your insight right now. Please try again.';
    }

    final raw = result['text']?.toString().trim() ?? '';

    if (raw.isEmpty) {
      return 'Could not generate your insight right now. Please try again.';
    }

    // 12. Remove Markdown and unwanted formatting
    var cleanInsight = raw
        .replaceAll(
          RegExp(
            r'^\s*(?:[•*\-]|\d+[.)])\s*',
            multiLine: true,
          ),
          '',
        )
        .replaceAll(
          RegExp(
            r'\b(?:Insight|Recommendation|Tip)\s*:\s*',
            caseSensitive: false,
          ),
          '',
        )
        .replaceAll(
          RegExp(r'[*_`#]+'),
          '',
        )
        .replaceAll(
          RegExp(r'\s+'),
          ' ',
        )
        .trim();

    // 13. Keep the insight short for the UI
    if (cleanInsight.length > 220) {
      final partial = cleanInsight.substring(0, 217);

      final space = partial.lastIndexOf(' ');

      cleanInsight = '${partial.substring(
        0,
        space > 130 ? space : partial.length,
      )}...';
    }

    // 14. Return final insight
    return cleanInsight.isNotEmpty ? cleanInsight : noData;
  } catch (error) {
    debugPrint('Journal Insight Error: $error');

    return 'Could not generate your insight right now. Please try again.';
  }
}
