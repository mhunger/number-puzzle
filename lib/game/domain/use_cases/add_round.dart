import 'dart:math';

import '../../../shared/constants/game_constants.dart';
import '../entities/game_board.dart';
import '../entities/game_cell.dart';
import '../entities/round_addition_result.dart';

final class MaxRoundsExceededException implements Exception {
  const MaxRoundsExceededException();

  @override
  String toString() => 'MaxRoundsExceededException: no rounds remaining.';
}

final class AddRound {
  final Random _random;

  AddRound({Random? random}) : _random = random ?? Random();

  /// Appends new cells equal to the active cell count, then
  /// [GameConstants.paddingRowCount] empty rows. Increments [GameBoard.roundsUsed].
  /// Throws [MaxRoundsExceededException] if [GameBoard.canAddRound] is false.
  RoundAdditionResult call(GameBoard board) {
    if (!board.canAddRound) throw const MaxRoundsExceededException();

    final int activeCount = board.activeCount();
    final int newRound = board.roundsUsed + 1;

    final List<GameCell?> newCells = List.generate(
      activeCount,
      (_) => GameCell(
        value: _random.nextInt(GameConstants.maxNumber) + GameConstants.minNumber,
        state: CellState.active,
        roundAddedIn: newRound,
      ),
    );

    // Pad to complete the last row if the new cells don't fill it exactly
    final int remainder = newCells.length % board.columnCount;
    final int trailingNulls =
        remainder == 0 ? 0 : board.columnCount - remainder;
    final int paddingNulls =
        GameConstants.paddingRowCount * board.columnCount;

    final List<GameCell?> appendedCells = [
      ...newCells,
      ...List<GameCell?>.filled(trailingNulls, null),
      ...List<GameCell?>.filled(paddingNulls, null),
    ];

    final int addedRows = appendedCells.length ~/ board.columnCount;

    return RoundAdditionResult(
      updatedBoard: board.copyWith(
        cells: [...board.cells, ...appendedCells],
        totalRowCount: board.totalRowCount + addedRows,
        roundsUsed: newRound,
      ),
      roundNumber: newRound,
      cellsAdded: activeCount,
    );
  }
}
