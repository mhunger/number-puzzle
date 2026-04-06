import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/game_board.dart';
import '../../domain/repositories/game_repository.dart';
import '../../domain/use_cases/add_round.dart';
import '../../domain/use_cases/apply_match.dart';
import '../../domain/use_cases/complete_stage.dart';
import '../../domain/use_cases/find_hint.dart';
import '../../domain/use_cases/find_valid_pairs.dart';
import '../../domain/value_objects/cell_position.dart';
import '../../domain/value_objects/match_pair.dart';
import '../../../scoring/domain/repositories/score_repository.dart';
import 'game_state.dart';

final class GameCubit extends Cubit<GameState> {
  final GameRepository _gameRepository;
  final ScoreRepository _scoreRepository;
  final FindValidPairs _findValidPairs;
  final ApplyMatch _applyMatch;
  final AddRound _addRound;
  final CompleteStage _completeStage;
  final FindHint _findHint;

  GameCubit({
    required GameRepository gameRepository,
    required ScoreRepository scoreRepository,
    required FindValidPairs findValidPairs,
    required ApplyMatch applyMatch,
    required AddRound addRound,
    required CompleteStage completeStage,
    required FindHint findHint,
  })  : _gameRepository = gameRepository,
        _scoreRepository = scoreRepository,
        _findValidPairs = findValidPairs,
        _applyMatch = applyMatch,
        _addRound = addRound,
        _completeStage = completeStage,
        _findHint = findHint,
        super(GameState.initial());

  Future<void> loadGame() async {
    emit(GameState.initial());
    try {
      final int stageNumber = await _gameRepository.loadCurrentStage();
      GameBoard? board = await _gameRepository.loadCurrentBoard();
      board ??= await _gameRepository.createBoard(stageNumber: stageNumber);
      final int totalScore = await _scoreRepository.loadTotalScore();

      emit(GameState(
        status: GameStatus.playing,
        board: board,
        totalScore: totalScore,
        currentRound: board.roundsUsed,
      ));
    } catch (e) {
      emit(GameState(
        status: GameStatus.error,
        totalScore: 0,
        currentRound: 0,
        errorMessage: e.toString(),
      ));
    }
  }

  void onDragStart(CellPosition position) {
    emit(state.copyWith(
      dragStart: position,
      dragCurrent: position,
      highlightedPair: null,
      hintPairCount: null,
    ));
  }

  void onDragUpdate(CellPosition position) {
    emit(state.copyWith(dragCurrent: position));
  }

  Future<void> onDragEnd(CellPosition position) async {
    final CellPosition? start = state.dragStart;
    final GameBoard? board = state.board;
    if (start == null || board == null) {
      _clearDrag();
      return;
    }

    // Ignore drag to same cell
    if (start == position) {
      _clearDrag();
      return;
    }

    final MatchPair pair = MatchPair(first: start, second: position);

    // Check validity before applying
    final List<MatchPair> validPairs = _findValidPairs(board);
    final bool isValid = validPairs.any((p) =>
        (p.first == pair.first && p.second == pair.second) ||
        (p.first == pair.second && p.second == pair.first));

    if (!isValid) {
      _clearDrag();
      return;
    }

    final (:updatedBoard, :result) = _applyMatch(board: board, pair: pair);
    await _scoreRepository.addToScore(points: result.pointsEarned);
    final int newScore = state.totalScore + result.pointsEarned;
    await _gameRepository.saveBoard(updatedBoard);

    if (updatedBoard.isCleared) {
      emit(state.copyWith(
        status: GameStatus.stageComplete,
        board: updatedBoard,
        totalScore: newScore,
        dragStart: null,
        dragCurrent: null,
      ));
      return;
    }

    if (updatedBoard.isExhausted) {
      emit(state.copyWith(
        status: GameStatus.sessionExhausted,
        board: updatedBoard,
        totalScore: newScore,
        dragStart: null,
        dragCurrent: null,
      ));
      return;
    }

    emit(state.copyWith(
      board: updatedBoard,
      totalScore: newScore,
      dragStart: null,
      dragCurrent: null,
    ));
  }

  Future<void> addRound() async {
    final GameBoard? board = state.board;
    if (board == null || !board.canAddRound) return;

    final result = _addRound(board);
    await _gameRepository.saveBoard(result.updatedBoard);

    emit(state.copyWith(
      board: result.updatedBoard,
      currentRound: result.roundNumber,
    ));
  }

  void requestHint() {
    final GameBoard? board = state.board;
    if (board == null) return;

    final (:hint, :totalPairs) = _findHint(board);
    emit(state.copyWith(
      highlightedPair: hint,
      hintPairCount: totalPairs,
    ));
  }

  Future<void> advanceToNextStage() async {
    final GameBoard? board = state.board;
    if (board == null) return;

    final int nextStage = _completeStage(board);
    await _gameRepository.clearBoard(stageNumber: board.stageNumber);
    await _gameRepository.saveCurrentStage(stageNumber: nextStage);

    final GameBoard newBoard =
        await _gameRepository.createBoard(stageNumber: nextStage);
    await _gameRepository.saveBoard(newBoard);
    final int totalScore = await _scoreRepository.loadTotalScore();

    emit(GameState(
      status: GameStatus.playing,
      board: newBoard,
      totalScore: totalScore,
      currentRound: 0,
    ));
  }

  void cancelDrag() => _clearDrag();

  void _clearDrag() {
    emit(state.copyWith(dragStart: null, dragCurrent: null));
  }
}
