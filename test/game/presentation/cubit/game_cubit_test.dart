import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:math_game/game/domain/entities/game_board.dart';
import 'package:math_game/game/domain/entities/game_cell.dart';
import 'package:math_game/game/domain/repositories/game_repository.dart';
import 'package:math_game/game/domain/use_cases/add_round.dart';
import 'package:math_game/game/domain/use_cases/apply_match.dart';
import 'package:math_game/game/domain/use_cases/complete_stage.dart';
import 'package:math_game/game/domain/use_cases/find_hint.dart';
import 'package:math_game/game/domain/use_cases/find_valid_pairs.dart';
import 'package:math_game/game/domain/value_objects/cell_position.dart';
import 'package:math_game/game/domain/value_objects/match_pair.dart';
import 'package:math_game/game/presentation/cubit/game_cubit.dart';
import 'package:math_game/game/presentation/cubit/game_state.dart';
import 'package:math_game/scoring/domain/repositories/score_repository.dart';
import 'package:math_game/shared/constants/game_constants.dart';

// Mocks
class MockGameRepository extends Mock implements GameRepository {}
class MockScoreRepository extends Mock implements ScoreRepository {}

// Fakes needed for mocktail's registerFallbackValue
class FakeGameBoard extends Fake implements GameBoard {}
class FakeMatchPair extends Fake implements MatchPair {}

// Builds a simple board with given cells in first row, rest null
GameBoard makeBoard({
  required List<int?> row0,
  int stageNumber = 1,
  int roundsUsed = 0,
  int totalRowCount = 2,
}) {
  final int cols = GameConstants.columnCount;
  assert(row0.length == cols);
  final List<GameCell?> cells = [
    ...row0.map((v) => v == null
        ? null
        : GameCell(value: v, state: CellState.active, roundAddedIn: 0)),
    ...List<GameCell?>.filled(cols, null),
  ];
  return GameBoard(
    stageNumber: stageNumber,
    columnCount: cols,
    cells: cells,
    totalRowCount: totalRowCount,
    roundsUsed: roundsUsed,
    maxRounds: GameConstants.maxRoundsPerStage,
  );
}

GameCubit makeCubit({
  required MockGameRepository gameRepo,
  required MockScoreRepository scoreRepo,
}) =>
    GameCubit(
      gameRepository: gameRepo,
      scoreRepository: scoreRepo,
      findValidPairs: const FindValidPairs(),
      applyMatch: ApplyMatch(),
      addRound: AddRound(),
      completeStage: const CompleteStage(),
      findHint: const FindHint(),
    );

void main() {
  late MockGameRepository gameRepo;
  late MockScoreRepository scoreRepo;

  setUpAll(() {
    registerFallbackValue(FakeGameBoard());
    registerFallbackValue(FakeMatchPair());
  });

  setUp(() {
    gameRepo = MockGameRepository();
    scoreRepo = MockScoreRepository();
  });

  group('GameCubit — loadGame', () {
    blocTest<GameCubit, GameState>(
      'emits loading then playing when board exists',
      build: () {
        final board = makeBoard(row0: [1, null, null, null, null, null, null, null, null]);
        when(() => gameRepo.loadCurrentStage()).thenAnswer((_) async => 1);
        when(() => gameRepo.loadCurrentBoard()).thenAnswer((_) async => board);
        when(() => scoreRepo.loadTotalScore()).thenAnswer((_) async => 100);
        return makeCubit(gameRepo: gameRepo, scoreRepo: scoreRepo);
      },
      act: (cubit) => cubit.loadGame(),
      expect: () => [
        isA<GameState>().having((s) => s.status, 'status', GameStatus.loading),
        isA<GameState>()
            .having((s) => s.status, 'status', GameStatus.playing)
            .having((s) => s.totalScore, 'totalScore', 100),
      ],
    );

    blocTest<GameCubit, GameState>(
      'creates new board when none exists',
      build: () {
        final board = makeBoard(row0: [1, null, null, null, null, null, null, null, null]);
        when(() => gameRepo.loadCurrentStage()).thenAnswer((_) async => 1);
        when(() => gameRepo.loadCurrentBoard()).thenAnswer((_) async => null);
        when(() => gameRepo.createBoard(stageNumber: 1))
            .thenAnswer((_) async => board);
        when(() => scoreRepo.loadTotalScore()).thenAnswer((_) async => 0);
        return makeCubit(gameRepo: gameRepo, scoreRepo: scoreRepo);
      },
      act: (cubit) => cubit.loadGame(),
      verify: (_) {
        verify(() => gameRepo.createBoard(stageNumber: 1)).called(1);
      },
    );
  });

  group('GameCubit — drag', () {
    test('onDragStart sets dragStart and clears hint', () {
      final cubit = makeCubit(gameRepo: gameRepo, scoreRepo: scoreRepo);
      cubit.onDragStart(const CellPosition(row: 0, col: 0));
      expect(cubit.state.dragStart, const CellPosition(row: 0, col: 0));
      expect(cubit.state.highlightedPair, isNull);
    });

    test('onDragUpdate sets dragCurrent', () {
      final cubit = makeCubit(gameRepo: gameRepo, scoreRepo: scoreRepo);
      cubit.onDragUpdate(const CellPosition(row: 1, col: 1));
      expect(cubit.state.dragCurrent, const CellPosition(row: 1, col: 1));
    });

    test('cancelDrag clears drag positions', () {
      final cubit = makeCubit(gameRepo: gameRepo, scoreRepo: scoreRepo);
      cubit.onDragStart(const CellPosition(row: 0, col: 0));
      cubit.cancelDrag();
      expect(cubit.state.dragStart, isNull);
      expect(cubit.state.dragCurrent, isNull);
    });
  });

  group('GameCubit — onDragEnd', () {
    blocTest<GameCubit, GameState>(
      'valid match updates board and score',
      build: () {
        final board = makeBoard(
          row0: [4, 4, null, null, null, null, null, null, null],
        );
        when(() => scoreRepo.addToScore(points: any(named: 'points')))
            .thenAnswer((_) async {});
        when(() => gameRepo.saveBoard(any())).thenAnswer((_) async {});
        return makeCubit(gameRepo: gameRepo, scoreRepo: scoreRepo)
          ..emit(GameState(
            status: GameStatus.playing,
            board: board,
            totalScore: 0,
            currentRound: 0,
            dragStart: const CellPosition(row: 0, col: 0),
          ));
      },
      act: (cubit) =>
          cubit.onDragEnd(const CellPosition(row: 0, col: 1)),
      expect: () => [
        isA<GameState>()
            .having((s) => s.totalScore, 'totalScore', 10)
            .having((s) => s.dragStart, 'dragStart', isNull),
      ],
    );

    blocTest<GameCubit, GameState>(
      'invalid match clears drag without changing score',
      build: () {
        final board = makeBoard(
          row0: [4, 3, null, null, null, null, null, null, null],
        );
        return makeCubit(gameRepo: gameRepo, scoreRepo: scoreRepo)
          ..emit(GameState(
            status: GameStatus.playing,
            board: board,
            totalScore: 50,
            currentRound: 0,
            dragStart: const CellPosition(row: 0, col: 0),
          ));
      },
      act: (cubit) =>
          cubit.onDragEnd(const CellPosition(row: 0, col: 1)),
      expect: () => [
        isA<GameState>()
            .having((s) => s.totalScore, 'totalScore', 50)
            .having((s) => s.dragStart, 'dragStart', isNull),
      ],
    );

    blocTest<GameCubit, GameState>(
      'clearing last pair emits stageComplete',
      build: () {
        // Single matching pair — clearing it empties the board
        final board = makeBoard(
          row0: [5, 5, null, null, null, null, null, null, null],
        );
        when(() => scoreRepo.addToScore(points: any(named: 'points')))
            .thenAnswer((_) async {});
        when(() => gameRepo.saveBoard(any())).thenAnswer((_) async {});
        return makeCubit(gameRepo: gameRepo, scoreRepo: scoreRepo)
          ..emit(GameState(
            status: GameStatus.playing,
            board: board,
            totalScore: 0,
            currentRound: 0,
            dragStart: const CellPosition(row: 0, col: 0),
          ));
      },
      act: (cubit) =>
          cubit.onDragEnd(const CellPosition(row: 0, col: 1)),
      expect: () => [
        isA<GameState>().having(
            (s) => s.status, 'status', GameStatus.stageComplete),
      ],
    );
  });

  group('GameCubit — addRound', () {
    blocTest<GameCubit, GameState>(
      'appends new rows and increments currentRound',
      build: () {
        final board = makeBoard(
          row0: [1, null, null, null, null, null, null, null, null],
        );
        when(() => gameRepo.saveBoard(any())).thenAnswer((_) async {});
        return makeCubit(gameRepo: gameRepo, scoreRepo: scoreRepo)
          ..emit(GameState(
            status: GameStatus.playing,
            board: board,
            totalScore: 0,
            currentRound: 0,
          ));
      },
      act: (cubit) => cubit.addRound(),
      expect: () => [
        isA<GameState>().having((s) => s.currentRound, 'currentRound', 1),
      ],
    );
  });

  group('GameCubit — requestHint', () {
    test('sets highlightedPair and hintPairCount', () {
      final board = makeBoard(
        row0: [3, 7, null, null, null, null, null, null, null],
      );
      final cubit = makeCubit(gameRepo: gameRepo, scoreRepo: scoreRepo)
        ..emit(GameState(
          status: GameStatus.playing,
          board: board,
          totalScore: 0,
          currentRound: 0,
        ));
      cubit.requestHint();
      expect(cubit.state.highlightedPair, isNotNull);
      expect(cubit.state.hintPairCount, greaterThan(0));
    });

    test('sets null hint on board with no valid pairs', () {
      final board = makeBoard(
        row0: [1, null, null, null, null, null, null, null, null],
      );
      final cubit = makeCubit(gameRepo: gameRepo, scoreRepo: scoreRepo)
        ..emit(GameState(
          status: GameStatus.playing,
          board: board,
          totalScore: 0,
          currentRound: 0,
        ));
      cubit.requestHint();
      expect(cubit.state.highlightedPair, isNull);
      expect(cubit.state.hintPairCount, 0);
    });
  });
}
