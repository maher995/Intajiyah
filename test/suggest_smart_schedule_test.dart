import 'package:flutter_test/flutter_test.dart';
import '../lib/custom_code/functions/suggest_smart_schedule.dart';

void main() {
  group('FR-11: Smart Task Scheduling Unit Tests', () {

    test('UT-19: Morning energy with high priority', () {
      final result = suggestSmartSchedule('high', 'morning', null);

      expect(result!.hour, 9);
      expect(result.minute, 0);
    });

    test('UT-20: Afternoon energy with medium priority', () {
      final result = suggestSmartSchedule('medium', 'afternoon', null);

      expect(result!.hour, 16);
      expect(result.minute, 0);
    });

    test('UT-21: Evening energy with low priority', () {
      final result = suggestSmartSchedule('low', 'evening', null);

      expect(result!.hour, 22);
      expect(result.minute, 0);
    });

    test('UT-22: Adds task duration correctly', () {
      final result = suggestSmartSchedule('high', 'morning', 30);

      expect(result!.hour, 9);
      expect(result.minute, 30);
    });

    test('UT-23: Handles null energy and priority', () {
      final result = suggestSmartSchedule(null, null, null);

      expect(result!.hour, 9);
      expect(result.minute, 0);
    });

    test('UT-24: Afternoon high priority with 60-minute duration', () {
      final result = suggestSmartSchedule('high', 'afternoon', 60);

      expect(result!.hour, 15);
      expect(result.minute, 0);
    });

  });
}
