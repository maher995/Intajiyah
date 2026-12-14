import 'package:flutter_test/flutter_test.dart';
import '../lib/custom_code/functions/minutes_to_seconds.dart';

void main() {
  group('FR-12: Minutes to Seconds Unit Tests', () {
    test('UT-14: Converts 5 minutes to seconds', () {
      expect(minutesToSeconds(5), 300);
    });

    test('UT-15: Converts 25 minutes to seconds', () {
      expect(minutesToSeconds(25), 1500);
    });

    test('UT-16: Handles zero minutes', () {
      expect(minutesToSeconds(0), 0);
    });

    test('UT-17: Handles null input', () {
      expect(minutesToSeconds(null), 0);
    });

    test('UT-18: Converts 60 minutes to seconds', () {
      expect(minutesToSeconds(60), 3600);
    });
  });
}