import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:math_game/game/domain/entities/game_cell.dart';
import 'package:math_game/game/domain/use_cases/add_round.dart';
import 'package:math_game/shared/constants/game_constants.dart';

import 'find_valid_pairs_test.dart';

void main() {
  group('AddRound', () {
    test('appends exactly activeCount new cells', () {
      // 3 active cells in a 9-col board
      final board = boardFrom([
        [1, 2, 3, null, null, null, null, null, null],
        List<int?>.filled(9, null),
      ]);
      final result = AddRound(random: Random(42))(board);
      expect(result.cellsAdded, 3);

      final newCells = result.updatedBoard.cells
          .skip(board.cells.length)
          .whereType<GameCell>()
          .where((c) => c.isActive)
          .toList();
      expect(newCells.length, 3);
    });

    test('increments roundsUsed by 1', () {
      final board = boardFrom([
        [1, null, null, null, null, null, null, null, null],
      ]);
      final result = AddRound()(board);
      expect(result.updatedBoard.roundsUsed, 1);
      expect(result.roundNumber, 1);
    });

    test('adds padding rows after new cells', () {
      final board = boardFrom([
        [1, null, null, null, null, null, null, null, null],
      ]);
      final int rowsBefore = board.totalRowCount;
      final result = AddRound(random: Random(0))(board);

      // 1 active cell → 1 new cell → fits in 1 row → 5 padding rows
      final int addedRows = result.updatedBoard.totalRowCount - rowsBefore;
      expect(addedRows, greaterThanOrEqualTo(GameConstants.paddingRowCount));
    });

    test('new cells have roundAddedIn equal to new round number', () {
      final board = boardFrom([
        [1, 2, null, null, null, null, null, null, null],
      ]);
      final result = AddRound(random: Random(0))(board);
      final newActiveCells = result.updatedBoard.cells
          .skip(board.cells.length)
          .whereType<GameCell>()
          .where((c) => c.isActive)
          .toList();
      for (final cell in newActiveCells) {
        expect(cell.roundAddedIn, result.roundNumber);
      }
    });

    test('new cell values are between 1 and 9 inclusive', () {
      final board = boardFrom([
        [1, 2, 3, 4, 5, 6, 7, 8, 9],
      ]);
      final result = AddRound(random: Random(123))(board);
      final newCells = result.updatedBoard.cells
          .skip(board.cells.length)
          .whereType<GameCell>()
          .where((c) => c.isActive)
          .toList();
      for (final cell in newCells) {
        expect(cell.value, inInclusiveRange(1, 9));
      }
    });

    test('is deterministic with a seeded Random', () {
      final board = boardFrom([
        [1, 2, 3, null, null, null, null, null, null],
      ]);
      final result1 = AddRound(random: Random(99))(board);
      final result2 = AddRound(random: Random(99))(board);
      final values1 = result1.updatedBoard.cells.whereType<GameCell>().map((c) => c.value).toList();
      final values2 = result2.updatedBoard.cells.whereType<GameCell>().map((c) => c.value).toList();
      expect(values1, equals(values2));
    });

    test('throws MaxRoundsExceededException when no rounds remain', () {
      final board = boardFrom(
        [
          [1, null, null, null, null, null, null, null, null],
        ],
        roundsUsed: GameConstants.maxRoundsPerStage,
      );
      expect(() => AddRound()(board), throwsA(isA<MaxRoundsExceededException>()));
    });
  });
}
