import 'package:flutter_test/flutter_test.dart';
import '../lib/custom_code/functions/calculate_average_energy.dart';

void main() {
  group('FR-9: Average Energy Calculation Unit Tests', () {

    test('UT-05: Calculates average energy correctly', () {
      final values = [0.8, 0.6, 0.7];

      expect(calculateAverageEnergy(values), '70%');
    });

    test('UT-06: Handles maximum energy values', () {
      final values = [1.0, 1.0];

      expect(calculateAverageEnergy(values), '100%');
    });

    test('UT-07: Handles empty energy records', () {
      expect(calculateAverageEnergy([]), '0%');
    });

    test('UT-08: Handles a single energy value', () {
      expect(calculateAverageEnergy([0.5]), '50%');
    });

    test('UT-09: Rounds average energy percentage', () {
      final values = [0.625];

      expect(calculateAverageEnergy(values), '63%');
    });

  });
}
