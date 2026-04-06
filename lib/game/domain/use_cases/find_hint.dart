import '../entities/game_board.dart';
import '../value_objects/match_pair.dart';
import 'find_valid_pairs.dart';

final class FindHint {
  final FindValidPairs _findValidPairs;

  const FindHint({FindValidPairs findValidPairs = const FindValidPairs()})
      : _findValidPairs = findValidPairs;

  /// Returns the first valid pair as a hint and the total count of valid pairs.
  ({MatchPair? hint, int totalPairs}) call(GameBoard board) {
    final List<MatchPair> pairs = _findValidPairs(board);
    return (hint: pairs.firstOrNull, totalPairs: pairs.length);
  }
}
