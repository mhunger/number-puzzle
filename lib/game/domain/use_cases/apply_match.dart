import '../../../shared/constants/game_constants.dart';
import '../entities/game_board.dart';
import '../entities/game_cell.dart';
import '../entities/match_result.dart';
import '../value_objects/match_pair.dart';
import 'find_valid_pairs.dart';

final class InvalidMatchException implements Exception {
  final String message;
  const InvalidMatchException(this.message);

  @override
  String toString() => 'InvalidMatchException: $message';
}

final class ApplyMatch {
  final FindValidPairs _findValidPairs;

  const ApplyMatch({FindValidPairs findValidPairs = const FindValidPairs()})
      : _findValidPairs = findValidPairs;

  /// Validates [pair], greys both cells, returns updated board + match result.
  /// Throws [InvalidMatchException] if the pair is not currently valid.
  ({GameBoard updatedBoard, MatchResult result}) call({
    required GameBoard board,
    required MatchPair pair,
  }) {
    final List<MatchPair> validPairs = _findValidPairs(board);
    final bool isValid = validPairs.any((p) =>
        (p.first == pair.first && p.second == pair.second) ||
        (p.first == pair.second && p.second == pair.first));

    if (!isValid) {
      throw const InvalidMatchException('The selected pair is not a valid match.');
    }

    final GameCell cellA = board.cellAt(pair.first)!;
    final GameCell cellB = board.cellAt(pair.second)!;

    final List<GameCell?> updatedCells = List<GameCell?>.of(board.cells);
    final int indexA = pair.first.row * board.columnCount + pair.first.col;
    final int indexB = pair.second.row * board.columnCount + pair.second.col;
    updatedCells[indexA] = cellA.copyWith(state: CellState.greyed);
    updatedCells[indexB] = cellB.copyWith(state: CellState.greyed);

    final int rowDistance = (pair.first.row - pair.second.row).abs();
    final int multiplier = rowDistance == 0 ? 1 : rowDistance + 1;
    final int points = GameConstants.basePointsPerPair * multiplier;

    return (
      updatedBoard: board.copyWith(cells: updatedCells),
      result: MatchResult(
        pair: pair,
        pointsEarned: points,
        rowDistance: rowDistance,
      ),
    );
  }
}
