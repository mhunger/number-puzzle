import 'dart:math';

import '../.././../shared/constants/game_constants.dart';

final class CalculateScore {
  const CalculateScore();

  /// Returns points for removing a pair separated by [rowDistance] rows.
  /// Same row = distance 0 → ×1. Adjacent = distance 1 → ×2. N apart → ×(N+1).
  int call({required int rowDistance}) {
    final int multiplier = max(1, rowDistance + 1);
    return GameConstants.basePointsPerPair * multiplier;
  }
}
