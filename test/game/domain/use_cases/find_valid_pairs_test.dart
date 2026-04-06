import 'package:flutter_test/flutter_test.dart';
import 'package:math_game/game/domain/entities/game_board.dart';
import 'package:math_game/game/domain/entities/game_cell.dart';
import 'package:math_game/game/domain/use_cases/find_valid_pairs.dart';
import 'package:math_game/game/domain/value_objects/cell_position.dart';
import 'package:math_game/game/domain/value_objects/match_pair.dart';
import 'package:math_game/shared/constants/game_constants.dart';

// Builds a board from a 2D list of nullable ints.
// null = empty/padding cell, int = active cell with that value.
GameBoard boardFrom(List<List<int?>> rows, {int roundsUsed = 0}) {
  final int cols = GameConstants.columnCount;
  final List<GameCell?> cells = [];
  for (final List<int?> row in rows) {
    assert(row.length == cols, 'Each row must have exactly $cols columns');
    for (final int? value in row) {
      cells.add(value == null
          ? null
          : GameCell(value: value, state: CellState.active, roundAddedIn: 0));
    }
  }
  return GameBoard(
    stageNumber: 1,
    columnCount: cols,
    cells: cells,
    totalRowCount: rows.length,
    roundsUsed: roundsUsed,
    maxRounds: GameConstants.maxRoundsPerStage,
  );
}

// Replaces a cell at a position with a greyed version.
GameBoard withGreyed(GameBoard board, CellPosition position) {
  final List<GameCell?> cells = List.of(board.cells);
  final int index = position.row * board.columnCount + position.col;
  final GameCell? existing = cells[index];
  if (existing != null) {
    cells[index] = existing.copyWith(state: CellState.greyed);
  }
  return board.copyWith(cells: cells);
}

bool containsPair(List<MatchPair> pairs, CellPosition a, CellPosition b) {
  return pairs.any((p) =>
      (p.first == a && p.second == b) || (p.first == b && p.second == a));
}

void main() {
  const FindValidPairs findValidPairs = FindValidPairs();

  // 9 nulls for an empty row
  List<int?> emptyRow() => List<int?>.filled(9, null);

  group('FindValidPairs — horizontal adjacent', () {
    test('finds equal numbers side by side', () {
      final GameBoard board = boardFrom([
        [4, 4, null, null, null, null, null, null, null],
        emptyRow(),
      ]);
      final List<MatchPair> pairs = findValidPairs(board);
      expect(containsPair(pairs, const CellPosition(row: 0, col: 0), const CellPosition(row: 0, col: 1)), isTrue);
    });

    test('finds sum-10 numbers side by side', () {
      final GameBoard board = boardFrom([
        [3, 7, null, null, null, null, null, null, null],
        emptyRow(),
      ]);
      expect(containsPair(findValidPairs(board), const CellPosition(row: 0, col: 0), const CellPosition(row: 0, col: 1)), isTrue);
    });

    test('does not match non-adjacent cells in same row', () {
      final GameBoard board = boardFrom([
        [4, 1, 4, null, null, null, null, null, null],
        emptyRow(),
      ]);
      expect(containsPair(findValidPairs(board), const CellPosition(row: 0, col: 0), const CellPosition(row: 0, col: 2)), isFalse);
    });

    test('does not match when values do not equal or sum to 10', () {
      final GameBoard board = boardFrom([
        [3, 4, null, null, null, null, null, null, null],
        emptyRow(),
      ]);
      expect(findValidPairs(board).where((p) => p.first.row == 0 && p.second.row == 0), isEmpty);
    });
  });

  group('FindValidPairs — row-wrap', () {
    test('finds match at end of row N and start of row N+1', () {
      final GameBoard board = boardFrom([
        [null, null, null, null, null, null, null, null, 3],
        [7, null, null, null, null, null, null, null, null],
      ]);
      expect(containsPair(findValidPairs(board), const CellPosition(row: 0, col: 8), const CellPosition(row: 1, col: 0)), isTrue);
    });

    test('does not match when values are invalid', () {
      final GameBoard board = boardFrom([
        [null, null, null, null, null, null, null, null, 3],
        [4, null, null, null, null, null, null, null, null],
      ]);
      expect(containsPair(findValidPairs(board), const CellPosition(row: 0, col: 8), const CellPosition(row: 1, col: 0)), isFalse);
    });
  });

  group('FindValidPairs — vertical', () {
    test('finds match in same column with no cells between', () {
      final GameBoard board = boardFrom([
        [5, null, null, null, null, null, null, null, null],
        [5, null, null, null, null, null, null, null, null],
      ]);
      expect(containsPair(findValidPairs(board), const CellPosition(row: 0, col: 0), const CellPosition(row: 1, col: 0)), isTrue);
    });

    test('finds match skipping greyed cell between', () {
      GameBoard board = boardFrom([
        [5, null, null, null, null, null, null, null, null],
        [9, null, null, null, null, null, null, null, null],
        [5, null, null, null, null, null, null, null, null],
      ]);
      board = withGreyed(board, const CellPosition(row: 1, col: 0));
      expect(containsPair(findValidPairs(board), const CellPosition(row: 0, col: 0), const CellPosition(row: 2, col: 0)), isTrue);
    });

    test('does not match when active cell is between them', () {
      final GameBoard board = boardFrom([
        [5, null, null, null, null, null, null, null, null],
        [9, null, null, null, null, null, null, null, null],
        [5, null, null, null, null, null, null, null, null],
      ]);
      expect(containsPair(findValidPairs(board), const CellPosition(row: 0, col: 0), const CellPosition(row: 2, col: 0)), isFalse);
    });
  });

  group('FindValidPairs — diagonal', () {
    test('finds down-right diagonal match', () {
      final GameBoard board = boardFrom([
        [4, null, null, null, null, null, null, null, null],
        [null, 6, null, null, null, null, null, null, null],
      ]);
      expect(containsPair(findValidPairs(board), const CellPosition(row: 0, col: 0), const CellPosition(row: 1, col: 1)), isTrue);
    });

    test('finds down-left diagonal match', () {
      final GameBoard board = boardFrom([
        [null, 4, null, null, null, null, null, null, null],
        [6, null, null, null, null, null, null, null, null],
      ]);
      expect(containsPair(findValidPairs(board), const CellPosition(row: 0, col: 1), const CellPosition(row: 1, col: 0)), isTrue);
    });

    test('finds diagonal match skipping greyed cell', () {
      GameBoard board = boardFrom([
        [4, null, null, null, null, null, null, null, null],
        [null, 9, null, null, null, null, null, null, null],
        [null, null, 6, null, null, null, null, null, null],
      ]);
      board = withGreyed(board, const CellPosition(row: 1, col: 1));
      expect(containsPair(findValidPairs(board), const CellPosition(row: 0, col: 0), const CellPosition(row: 2, col: 2)), isTrue);
    });

    test('does not match diagonal when active cell is between them', () {
      final GameBoard board = boardFrom([
        [4, null, null, null, null, null, null, null, null],
        [null, 9, null, null, null, null, null, null, null],
        [null, null, 6, null, null, null, null, null, null],
      ]);
      expect(containsPair(findValidPairs(board), const CellPosition(row: 0, col: 0), const CellPosition(row: 2, col: 2)), isFalse);
    });
  });

  group('FindValidPairs — edge cases', () {
    test('empty board returns empty list', () {
      final GameBoard board = boardFrom([emptyRow(), emptyRow()]);
      expect(findValidPairs(board), isEmpty);
    });

    test('single cell returns empty list', () {
      final GameBoard board = boardFrom([
        [5, null, null, null, null, null, null, null, null],
        emptyRow(),
      ]);
      expect(findValidPairs(board), isEmpty);
    });
  });
}
