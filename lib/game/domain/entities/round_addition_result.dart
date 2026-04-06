import 'package:freezed_annotation/freezed_annotation.dart';

import 'game_board.dart';

part 'round_addition_result.freezed.dart';

@freezed
abstract class RoundAdditionResult with _$RoundAdditionResult {
  const factory RoundAdditionResult({
    required GameBoard updatedBoard,
    required int roundNumber,
    required int cellsAdded,
  }) = _RoundAdditionResult;
}
