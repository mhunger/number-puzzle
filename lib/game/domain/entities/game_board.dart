import 'package:freezed_annotation/freezed_annotation.dart';

// ignore: unused_import (GameConstants is used in @Assert strings below, which
// freezed injects into the generated constructor — the analyzer can't see that)
// ignore: unused_import
import '../../../shared/constants/game_constants.dart';
import '../value_objects/cell_position.dart';
import 'game_cell.dart';

part 'game_board.freezed.dart';

@freezed
abstract class GameBoard with _$GameBoard {
  @Assert('columnCount == GameConstants.columnCount',
      'columnCount must equal GameConstants.columnCount')
  @Assert('maxRounds == GameConstants.maxRoundsPerStage',
      'maxRounds must equal GameConstants.maxRoundsPerStage')
  const factory GameBoard({
    required int stageNumber,
    required int columnCount,
    required List<GameCell?> cells,
    required int totalRowCount,
    required int roundsUsed,
    required int maxRounds,
  }) = _GameBoard;

  const GameBoard._();

  int indexFor(CellPosition position) =>
      position.row * columnCount + position.col;

  GameCell? cellAt(CellPosition position) {
    if (position.row < 0 ||
        position.row >= totalRowCount ||
        position.col < 0 ||
        position.col >= columnCount) {
      return null;
    }
    return cells[indexFor(position)];
  }

  int get activeCount =>
      cells.whereType<GameCell>().where((c) => c.isActive).length;

  bool get isCleared => activeCount == 0;

  bool get canAddRound => roundsUsed < maxRounds && !isCleared;

  bool get isExhausted => roundsUsed >= maxRounds && !isCleared;

  /// True when all rounds are used and cells remain (player failed the stage).
  /// Note: [isCleared] takes precedence — a cleared board is never "game over".
  /// During normal play, both [isGameOver] and [isCleared] are false.
  bool get isGameOver => isExhausted;
}
