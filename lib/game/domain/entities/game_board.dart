import 'package:freezed_annotation/freezed_annotation.dart';

import '../value_objects/cell_position.dart';
import 'game_cell.dart';

part 'game_board.freezed.dart';

@freezed
abstract class GameBoard with _$GameBoard {
  const factory GameBoard({
    required int stageNumber,
    required int columnCount,
    required List<GameCell?> cells,
    required int totalRowCount,
    required int roundsUsed,
    required int maxRounds,
  }) = _GameBoard;

  const GameBoard._();

  GameCell? cellAt(CellPosition position) {
    if (position.row < 0 || position.row >= totalRowCount) return null;
    if (position.col < 0 || position.col >= columnCount) return null;
    return cells[position.row * columnCount + position.col];
  }

  int activeCount() =>
      cells.whereType<GameCell>().where((c) => c.isActive).length;

  bool get isCleared => activeCount() == 0;

  bool get canAddRound => roundsUsed < maxRounds && !isCleared;

  bool get isExhausted => roundsUsed >= maxRounds && !isCleared;
}
