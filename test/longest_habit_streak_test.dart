import 'package:flutter_test/flutter_test.dart';
import '../lib/custom_code/functions/longest_habit_streak.dart';

void main() {
  group('FR-14: Longest Habit Streak Unit Tests', () {

    test('UT-01: Returns the highest streak', () {
      final records = [
        {'longest_count': 5},
        {'longest_count': 12},
        {'longest_count': 7},
      ];

      expect(longestHabitStreak(records), 12);
    });

    test('UT-02: Returns zero for empty records', () {
      expect(longestHabitStreak([]), 0);
    });

    test('UT-03: Handles null streak values', () {
      final records = [
        {'longest_count': null},
        {'longest_count': 8},
      ];

      expect(longestHabitStreak(records), 8);
    });

    test('UT-04: Returns zero when all streaks are zero', () {
      final records = [
        {'longest_count': 0},
        {'longest_count': 0},
      ];

      expect(longestHabitStreak(records), 0);
    });

  });
}