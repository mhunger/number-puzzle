import 'package:flutter_test/flutter_test.dart';
import 'package:math_game/game/domain/entities/game_board.dart';
import 'package:math_game/game/domain/entities/game_cell.dart';
import 'package:math_game/game/domain/use_cases/apply_match.dart';
import 'package:math_game/game/domain/value_objects/cell_position.dart';
import 'package:math_game/game/domain/value_objects/match_pair.dart';

import 'find_valid_pairs_test.dart';

void main() {
  final ApplyMatch applyMatch = ApplyMatch();

  group('ApplyMatch', () {
    test('greys both cells after a valid match', () {
      final GameBoard board = boardFrom([
        [4, 4, null, null, null, null, null, null, null],
        List<int?>.filled(9, null),
      ]);
      final pair = const MatchPair(
        first: CellPosition(row: 0, col: 0),
        second: CellPosition(row: 0, col: 1),
      );
      final result = applyMatch(board: board, pair: pair);
      expect(result.updatedBoard.cellAt(pair.first)?.isGreyed, isTrue);
      expect(result.updatedBoard.cellAt(pair.second)?.isGreyed, isTrue);
    });

    test('returns 10 points for same-row match', () {
      final GameBoard board = boardFrom([
        [5, 5, null, null, null, null, null, null, null],
        List<int?>.filled(9, null),
      ]);
      final result = applyMatch(
        board: board,
        pair: const MatchPair(
          first: CellPosition(row: 0, col: 0),
          second: CellPosition(row: 0, col: 1),
        ),
      );
      expect(result.result.pointsEarned, 10);
    });

    test('returns 20 points for adjacent-row match (distance 1)', () {
      final GameBoard board = boardFrom([
        [5, null, null, null, null, null, null, null, null],
        [5, null, null, null, null, null, null, null, null],
      ]);
      final result = applyMatch(
        board: board,
        pair: const MatchPair(
          first: CellPosition(row: 0, col: 0),
          second: CellPosition(row: 1, col: 0),
        ),
      );
      expect(result.result.pointsEarned, 20);
      expect(result.result.rowDistance, 1);
    });

    test('returns 30 points for distance-2 match (1 row between)', () {
      final GameBoard board = boardFrom([
        [5, null, null, null, null, null, null, null, null],
        [null, null, null, null, null, null, null, null, null],
        [5, null, null, null, null, null, null, null, null],
      ]);
      // Make middle row empty so vertical match is valid
      final result = applyMatch(
        board: board,
        pair: const MatchPair(
          first: CellPosition(row: 0, col: 0),
          second: CellPosition(row: 2, col: 0),
        ),
      );
      expect(result.result.pointsEarned, 30);
    });

    test('throws InvalidMatchException for invalid pair', () {
      final GameBoard board = boardFrom([
        [4, 3, null, null, null, null, null, null, null],
        List<int?>.filled(9, null),
      ]);
      expect(
        () => applyMatch(
          board: board,
          pair: const MatchPair(
            first: CellPosition(row: 0, col: 0),
            second: CellPosition(row: 0, col: 1),
          ),
        ),
        throwsA(isA<InvalidMatchException>()),
      );
    });

    test('does not mutate original board cells list', () {
      final GameBoard board = boardFrom([
        [4, 4, null, null, null, null, null, null, null],
        List<int?>.filled(9, null),
      ]);
      applyMatch(
        board: board,
        pair: const MatchPair(
          first: CellPosition(row: 0, col: 0),
          second: CellPosition(row: 0, col: 1),
        ),
      );
      expect(board.cellAt(const CellPosition(row: 0, col: 0))?.isActive, isTrue);
    });
  });
}
