# Math Puzzle Game — Full Implementation Plan

> **Status: COMPLETE** — All 6 phases implemented. 45/45 tests passing. `flutter analyze` clean.
> Completed: 2026-04-06

### Implementation Notes
- Drift generates `GameCell` / `GameSession` data classes that clash with domain entity names — use `import ... as domain` alias in `lib/game/data/repositories/game_repository_impl.dart`.
- `AppDatabase` has a `forTesting(QueryExecutor)` constructor for in-memory test databases (`NativeDatabase.memory()`).
- `main.dart` kept simple (no dot-shorthand syntax) to avoid build_runner analyzer version warnings.
- Drag line pixel tracking is local `StatefulWidget` state in `GameBoardWidget` — not stored in `GameState` — to keep UI concerns out of the cubit.
- `AddRound` constructor is not `const` (because `Random()` is not const-compatible).

---

## Context

Greenfield Flutter project. No code exists yet — only `game-specification.md` and `CLAUDE.md`. The goal is to build the complete game: a 9-column number-matching puzzle where players clear a board by removing pairs that are equal or sum to 10, across four spatial patterns. The project uses Clean Architecture (domain / data / presentation), Bloc/Cubit for state, and Drift for local persistence.

---

## Phase 1 — Project Setup

1. `flutter create math_game --org com.example --platforms ios,android` inside `/Users/michaelhunger/development/math-game`
2. Add to `pubspec.yaml`:
   - `flutter_bloc`, `equatable`
   - `drift`, `drift_flutter`
   - `freezed_annotation`, `json_annotation`
   - dev: `build_runner`, `freezed`, `drift_dev`, `bloc_test`, `mocktail`, `flutter_lints`
3. `flutter pub get` then verify `flutter doctor` is clean.

---

## Phase 2 — Domain Layer (pure Dart, no Flutter)

**Files to create** (run `dart run build_runner build` after each freezed file):

### Constants
- `lib/shared/constants/game_constants.dart` — `columnCount=9`, `maxRounds=5`, `paddingRows=5`, `viewportRows=7`, `matchSumTarget=10`, `basePoints=10`, `minNumber=1`, `maxNumber=9`

### Value Objects (freezed)
- `lib/game/domain/value_objects/cell_position.dart` — `{int row, int col}`
- `lib/game/domain/value_objects/match_pair.dart` — `{CellPosition first, CellPosition second}`

### Entities (freezed)
- `lib/game/domain/entities/game_cell.dart`
  - Fields: `int value`, `CellState state` (active/greyed), `int roundAddedIn`
  - Computed: `bool get isActive`, `bool get isGreyed`
- `lib/game/domain/entities/game_board.dart`
  - Fields: `int stageNumber`, `List<GameCell?> cells` (flat row-major, null=padding), `int totalRowCount`, `int columnCount`, `int roundsUsed`, `int maxRounds`
  - Computed: `GameCell? cellAt(CellPosition)`, `int activeCount()`, `bool get isCleared`, `bool get canAddRound`, `bool get isExhausted`
- `lib/game/domain/entities/match_result.dart` — `{MatchPair pair, int pointsEarned, int rowDistance}`
- `lib/game/domain/entities/round_addition_result.dart` — `{GameBoard updatedBoard, int roundNumber, int cellsAdded}`

### Repository Interfaces (abstract interface class)
- `lib/game/domain/repositories/game_repository.dart`
  - `Future<GameBoard?> loadCurrentBoard()`
  - `Future<void> saveBoard(GameBoard board)`
  - `Future<GameBoard> createBoard({required int stageNumber})`
  - `Future<void> clearBoard({required int stageNumber})`
  - `Future<int> loadCurrentStage()`
  - `Future<void> saveCurrentStage({required int stageNumber})`
- `lib/scoring/domain/repositories/score_repository.dart`
  - `Future<int> loadTotalScore()`
  - `Future<void> addToScore({required int points})`
  - `Future<void> resetScore()`

### Use Cases (one `call()` method each)
- `lib/scoring/domain/use_cases/calculate_score.dart`
  - `int call({required int rowDistance})` → `basePoints * max(1, rowDistance + 1)`
- `lib/game/domain/use_cases/find_valid_pairs.dart`
  - `List<MatchPair> call(GameBoard board)` — scans all 4 patterns
  - Pattern rules: horizontal-adjacent, row-wrap (col 8 → col 0 next row), vertical (skip greyed, stop at next active), diagonal ±1 col/row (skip greyed, stop at next active)
- `lib/game/domain/use_cases/apply_match.dart`
  - `({GameBoard updatedBoard, MatchResult result}) call({required GameBoard board, required MatchPair pair})`
  - Greys both cells, calculates score. Throws `InvalidMatchException` if pair not valid.
- `lib/game/domain/use_cases/add_round.dart`
  - `RoundAdditionResult call(GameBoard board)` — count active cells, generate that many random 1–9 numbers, append as new rows + 5 padding null rows, increment roundsUsed. Takes injectable `Random` for testability.
- `lib/game/domain/use_cases/complete_stage.dart`
  - `int call(GameBoard board)` → returns `stageNumber + 1`. Throws `BoardNotClearedYetException` if not cleared.
- `lib/game/domain/use_cases/find_hint.dart`
  - `({MatchPair? hint, int totalPairs}) call(GameBoard board)` — delegates to `FindValidPairs`, returns first pair + count.

### Unit Tests (test/ mirrors lib/)
Key cases for `FindValidPairs`:
- horizontal equal, horizontal sum-10, row-wrap, vertical with greyed skipped, vertical blocked by active, diagonal with greyed skipped, diagonal blocked by active, empty board returns [].

Key cases for `ApplyMatch`: cells become greyed, score formula at distances 0/1/2/N, invalid pair throws.

Key cases for `AddRound`: correct cell count appended, 5 padding rows added, roundsUsed incremented, throws at maxRounds, deterministic with seeded Random.

`CalculateScore`: rowDistance 0→10pts, 1→20pts, 2→30pts, 6→70pts.

---

## Phase 3 — Data Layer (Drift)

**Files:**

- `lib/game/data/database/app_database.dart` — Drift `@DriftDatabase`, 3 tables:
  - `GameSessions`: `id`, `stageNumber`, `roundsUsed`, `lastSaved`
  - `GameCells`: `id`, `sessionId` (FK→GameSessions), `rowIndex`, `colIndex`, `value`, `stateIndex`, `roundAddedIn`
  - `ScoreRecords`: `id`, `totalScore`, `lastUpdated` (single row, id=1)
- `lib/game/data/database/daos/game_session_dao.dart` — `getByStage`, `upsertSession`, `deleteSession`
- `lib/game/data/database/daos/cell_dao.dart` — `getCellsForSession`, `replaceAllCells`, `deleteCellsForSession`
- `lib/game/data/repositories/game_repository_impl.dart` — implements `GameRepository`; `saveBoard` runs in a transaction (upsert session + replace all cells)
- `lib/scoring/data/repositories/score_repository_impl.dart` — implements `ScoreRepository`; upserts the single `ScoreRecords` row

Run `dart run build_runner build` to generate `.g.dart` files.

---

## Phase 4 — Presentation: State & Cubit

- `lib/game/presentation/cubit/game_state.dart` (freezed):
  - `GameStatus` enum: `loading`, `playing`, `stageComplete`, `sessionExhausted`, `error`
  - `GameState`: `status`, `board?`, `totalScore`, `dragStart?`, `dragCurrent?`, `highlightedPair?`, `hintPairCount?`, `currentRound`

- `lib/game/presentation/cubit/game_cubit.dart`:
  - `loadGame()` — load stage → load/create board → load score → emit `playing`
  - `onDragStart(CellPosition)` — set dragStart, clear hint
  - `onDragUpdate(CellPosition)` — update dragCurrent (for line painter)
  - `onDragEnd(CellPosition)` — validate pair via FindValidPairs, apply match, add score, save board; emit `stageComplete` if cleared, `sessionExhausted` if rounds gone
  - `addRound()` — guard `canAddRound`, call AddRound, increment currentRound, save, emit
  - `requestHint()` — call FindHint, emit with highlightedPair + hintPairCount
  - `advanceToNextStage()` — clear old board, create new board, save stage, emit `playing`
  - `cancelDrag()` — clear drag state

- Tests in `test/game/presentation/cubit/game_cubit_test.dart` using `bloc_test` + `mocktail`.

---

## Phase 5 — Presentation: UI

- `lib/shared/constants/ui_constants.dart` — cell size, colors (highlighted color, greyed color)
- `lib/shared/theme/app_theme.dart`

- `lib/game/presentation/widgets/game_cell_widget.dart`
  - `GestureDetector` with `onLongPressStart` / `onLongPressMoveUpdate` / `onLongPressEnd`
  - Color: `cell.roundAddedIn == state.currentRound` → highlighted color; greyed → grey; else black
  - Shows hint highlight border when `position == state.highlightedPair.first/second`

- `lib/game/presentation/widgets/drag_line_painter.dart` — `CustomPainter` drawing a line from `dragStart` offset to `dragCurrent` offset

- `lib/game/presentation/widgets/game_board_widget.dart`
  - `ListView.builder` (itemExtent = cell size) building rows of 9 `GameCellWidget`s
  - `Stack` with `CustomPaint(painter: DragLinePainter(...))` overlaid
  - Position-to-grid math: `RenderBox.globalToLocal()` ÷ cellSize

- `lib/game/presentation/widgets/top_bar.dart` — `BlocSelector` on `(stageNumber, totalScore)` only
- `lib/game/presentation/widgets/bottom_bar.dart` — `BlocSelector` on `(roundsUsed, canAddRound, hintPairCount)`; "+" button and "?" button
- `lib/game/presentation/pages/game_page.dart` — `BlocProvider<GameCubit>` wrapping `Column(TopBar, Expanded(GameBoardWidget), BottomBar)`; dialogs/overlays for `stageComplete` and `sessionExhausted`

---

## Phase 6 — DI & Entry Point

- `lib/shared/di/injection.dart` — manual wiring: construct `AppDatabase` → DAOs → repositories → use cases → cubit
- `lib/main.dart` — `runApp` with `BlocProvider` providing `GameCubit`, calls `cubit.loadGame()` on init

---

## Implementation Order

1. Flutter create + pubspec
2. Constants + value objects + entities (run build_runner)
3. Repository interfaces
4. Use cases (domain only, all testable now)
5. Domain unit tests → green
6. Drift schema + DAOs + repository impls (run build_runner)
7. GameState + GameCubit
8. Cubit tests → green
9. UI widgets (cell → board → bars → page)
10. DI wiring + main.dart
11. Manual testing on simulator (all 4 patterns, round add, stage complete)
12. Edge case checks: row-wrap, greyed skipping, diagonal blocking

---

## Verification

- `flutter test` — all domain unit tests and cubit tests pass
- `flutter analyze` — zero issues
- Manual on iOS Simulator:
  - Tap-hold-drag a valid horizontal pair → both grey out, score updates
  - Tap-hold-drag a row-wrap pair (end of one row → start of next)
  - Tap-hold-drag a vertical pair with a greyed cell between them → works
  - Tap-hold-drag a vertical pair with an active cell between them → rejected
  - Same for diagonal
  - Clear all cells → stage complete dialog
  - Exhaust 5 rounds → session exhausted state
  - Kill and reopen app → resumes correct state
