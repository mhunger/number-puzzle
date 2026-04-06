import 'dart:math';

import '../../../shared/constants/game_constants.dart';
import '../entities/game_board.dart';
import '../entities/game_cell.dart';
import '../entities/round_addition_result.dart';
import '../value_objects/cell_position.dart';

final class MaxRoundsExceededException implements Exception {
  const MaxRoundsExceededException();

  @override
  String toString() => 'MaxRoundsExceededException: no rounds remaining.';
}

final class AddRound {
  final Random _random;

  AddRound({Random? random}) : _random = random ?? Random();

  /// Fills new cells into the next free rows on the board.
  ///
  /// "Next free row" = first row after the last row that contains any non-null
  /// cell (active or greyed). If the existing empty rows are enough to hold the
  /// new cells plus [GameConstants.paddingRowCount] empty padding rows, no new
  /// rows are added — the board size stays the same. Otherwise, the board is
  /// extended just enough to satisfy the padding requirement.
  ///
  /// Throws [MaxRoundsExceededException] if [GameBoard.canAddRound] is false.
  RoundAdditionResult call(GameBoard board) {
    if (!board.canAddRound) throw const MaxRoundsExceededException();

    final int activeCount = board.activeCount;
    final int newRound = board.roundsUsed + 1;

    final List<GameCell> newCells = List.generate(
      activeCount,
      (_) => GameCell(
        value: _random.nextInt(GameConstants.maxNumber) + GameConstants.minNumber,
        state: CellState.active,
        roundAddedIn: newRound,
      ),
    );

    // First row that has no cells (active or greyed).
    final int nextFreeRow = _nextFreeRow(board);

    // How many rows the new cells occupy (rounding up to fill complete rows).
    final int newRowCount =
        (activeCount + board.columnCount - 1) ~/ board.columnCount;

    // Total rows needed: nextFreeRow + newRows + min padding.
    final int rowsNeeded =
        nextFreeRow + newRowCount + GameConstants.paddingRowCount;

    // Only grow if the existing board isn't large enough.
    final int newTotalRowCount = max(board.totalRowCount, rowsNeeded);
    final int newTotalCells = newTotalRowCount * board.columnCount;

    // Start from the existing cell list, extended with nulls if needed.
    final List<GameCell?> newCellsList =
        List<GameCell?>.filled(newTotalCells, null);
    for (int i = 0; i < board.cells.length; i++) {
      newCellsList[i] = board.cells[i];
    }

    // Write the new cells left-to-right starting at nextFreeRow.
    for (int i = 0; i < newCells.length; i++) {
      final int row = nextFreeRow + i ~/ board.columnCount;
      final int col = i % board.columnCount;
      newCellsList[row * board.columnCount + col] = newCells[i];
    }

    return RoundAdditionResult(
      updatedBoard: board.copyWith(
        cells: newCellsList,
        totalRowCount: newTotalRowCount,
        roundsUsed: newRound,
      ),
      roundNumber: newRound,
      cellsAdded: activeCount,
    );
  }

  /// Returns the index of the first row after the last row that contains any
  /// non-null cell. Returns 0 if the board is entirely empty.
  int _nextFreeRow(GameBoard board) {
    for (int row = board.totalRowCount - 1; row >= 0; row--) {
      for (int col = 0; col < board.columnCount; col++) {
        if (board.cellAt(CellPosition(row: row, col: col)) != null) {
          return row + 1;
        }
      }
    }
    return 0;
  }
}
