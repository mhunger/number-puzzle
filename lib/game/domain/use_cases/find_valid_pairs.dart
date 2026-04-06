import '../../../shared/constants/game_constants.dart';
import '../entities/game_board.dart';
import '../entities/game_cell.dart';
import '../value_objects/cell_position.dart';
import '../value_objects/match_pair.dart';

final class FindValidPairs {
  const FindValidPairs();

  List<MatchPair> call(GameBoard board) {
    return [
      ..._findHorizontalAdjacent(board),
      ..._findRowWrap(board),
      ..._findVertical(board),
      ..._findDiagonal(board),
    ];
  }

  bool _isMatch(int a, int b) =>
      a == b || a + b == GameConstants.matchSumTarget;

  // Pattern 1: side-by-side in the same row
  List<MatchPair> _findHorizontalAdjacent(GameBoard board) {
    final List<MatchPair> pairs = [];
    for (int row = 0; row < board.totalRowCount; row++) {
      for (int col = 0; col < board.columnCount - 1; col++) {
        final GameCell? a = board.cellAt(CellPosition(row: row, col: col));
        final GameCell? b = board.cellAt(CellPosition(row: row, col: col + 1));
        if (a != null && b != null && a.isActive && b.isActive && _isMatch(a.value, b.value)) {
          pairs.add(MatchPair(
            first: CellPosition(row: row, col: col),
            second: CellPosition(row: row, col: col + 1),
          ));
        }
      }
    }
    return pairs;
  }

  // Pattern 2: last cell of row N → first cell of row N+1
  List<MatchPair> _findRowWrap(GameBoard board) {
    final List<MatchPair> pairs = [];
    final int lastCol = board.columnCount - 1;
    for (int row = 0; row < board.totalRowCount - 1; row++) {
      final GameCell? a = board.cellAt(CellPosition(row: row, col: lastCol));
      final GameCell? b = board.cellAt(CellPosition(row: row + 1, col: 0));
      if (a != null && b != null && a.isActive && b.isActive && _isMatch(a.value, b.value)) {
        pairs.add(MatchPair(
          first: CellPosition(row: row, col: lastCol),
          second: CellPosition(row: row + 1, col: 0),
        ));
      }
    }
    return pairs;
  }

  // Pattern 3: same column, no active cells between them
  List<MatchPair> _findVertical(GameBoard board) {
    final List<MatchPair> pairs = [];
    for (int col = 0; col < board.columnCount; col++) {
      // Find active cells in this column in order
      final List<int> activeRows = [];
      for (int row = 0; row < board.totalRowCount; row++) {
        final GameCell? cell = board.cellAt(CellPosition(row: row, col: col));
        if (cell != null && cell.isActive) {
          activeRows.add(row);
        }
      }
      // Check each consecutive pair of active cells — no active cells between
      // them (guaranteed since we collected them in order), and greyed cells
      // between are ignored per the spec.
      for (int i = 0; i < activeRows.length - 1; i++) {
        final int rowA = activeRows[i];
        final int rowB = activeRows[i + 1];
        final GameCell cellA = board.cellAt(CellPosition(row: rowA, col: col))!;
        final GameCell cellB = board.cellAt(CellPosition(row: rowB, col: col))!;
        if (_isMatch(cellA.value, cellB.value)) {
          pairs.add(MatchPair(
            first: CellPosition(row: rowA, col: col),
            second: CellPosition(row: rowB, col: col),
          ));
        }
      }
    }
    return pairs;
  }

  // Pattern 4: strict 1:1 diagonal (±1 col per row), no active cells between
  List<MatchPair> _findDiagonal(GameBoard board) {
    final List<MatchPair> pairs = [];
    for (int row = 0; row < board.totalRowCount; row++) {
      for (int col = 0; col < board.columnCount; col++) {
        final GameCell? origin = board.cellAt(CellPosition(row: row, col: col));
        if (origin == null || !origin.isActive) continue;

        // Explore both diagonal directions downward to avoid duplicate pairs
        for (final int colDelta in [-1, 1]) {
          int scanRow = row + 1;
          int scanCol = col + colDelta;
          while (scanRow < board.totalRowCount &&
              scanCol >= 0 &&
              scanCol < board.columnCount) {
            final GameCell? candidate = board.cellAt(CellPosition(row: scanRow, col: scanCol));
            if (candidate == null) break; // padding — diagonal stops here
            if (candidate.isActive) {
              if (_isMatch(origin.value, candidate.value)) {
                pairs.add(MatchPair(
                  first: CellPosition(row: row, col: col),
                  second: CellPosition(row: scanRow, col: scanCol),
                ));
              }
              break; // first active cell found — stop regardless of match
            }
            // greyed cell — keep scanning in the same diagonal direction
            scanRow++;
            scanCol += colDelta;
          }
        }
      }
    }
    return pairs;
  }
}
