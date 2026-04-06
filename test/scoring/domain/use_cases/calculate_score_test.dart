import 'package:flutter_test/flutter_test.dart';
import 'package:math_game/scoring/domain/use_cases/calculate_score.dart';

void main() {
  const CalculateScore calculateScore = CalculateScore();

  group('CalculateScore', () {
    test('same row (distance 0) returns 10 points', () {
      expect(calculateScore(rowDistance: 0), 10);
    });

    test('adjacent rows (distance 1) returns 20 points', () {
      expect(calculateScore(rowDistance: 1), 20);
    });

    test('1 row between (distance 2) returns 30 points', () {
      expect(calculateScore(rowDistance: 2), 30);
    });

    test('2 rows between (distance 3) returns 40 points', () {
      expect(calculateScore(rowDistance: 3), 40);
    });

    test('5 rows between (distance 6) returns 70 points', () {
      expect(calculateScore(rowDistance: 6), 70);
    });
  });
}
