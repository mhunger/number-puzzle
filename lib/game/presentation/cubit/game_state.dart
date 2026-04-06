import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/game_board.dart';
import '../../domain/value_objects/cell_position.dart';
import '../../domain/value_objects/match_pair.dart';

part 'game_state.freezed.dart';

enum GameStatus { loading, playing, stageComplete, sessionExhausted, error }

@freezed
abstract class GameState with _$GameState {
  const factory GameState({
    required GameStatus status,
    GameBoard? board,
    required int totalScore,
    required int currentRound,
    CellPosition? dragStart,
    CellPosition? dragCurrent,
    MatchPair? highlightedPair,
    int? hintPairCount,
    String? errorMessage,
  }) = _GameState;

  const GameState._();

  static GameState initial() => const GameState(
        status: GameStatus.loading,
        totalScore: 0,
        currentRound: 0,
      );
}
