# Flutter Full-Lib Review — Findings & Fix Plan

Source: flutter-review agent run on full `lib/` folder, 2026-04-06.

---

## Critical

### 1. `CalculateScore` use case is dead; scoring formula duplicated in `ApplyMatch`
**File:** `lib/game/domain/use_cases/apply_match.dart:46-48`
`ApplyMatch` has its own inline formula (`rowDistance == 0 ? 1 : rowDistance + 1`).
`lib/scoring/domain/use_cases/calculate_score.dart` contains the same formula and is never called.
**Fix:** Inject `CalculateScore` into `ApplyMatch` (constructor parameter); delete the inline formula.

### 2. Board-creation domain logic lives in the data layer
**File:** `lib/game/data/repositories/game_repository_impl.dart:90-113`
`createBoard()` encodes "stage N starts with N+1 filled rows" — a game rule — directly in the repository. Untestable without the database.
**Fix:** Extract a `CreateBoard` use case in `lib/game/domain/use_cases/`. Repository should accept a pre-built `GameBoard` for saving.

### 3. Redundant pair validation in `GameCubit` before calling `ApplyMatch`
**File:** `lib/game/presentation/cubit/game_cubit.dart:95-103`
`onDragEnd` re-runs `_findValidPairs` to validate the pair, but `ApplyMatch` already does this and throws `InvalidMatchException`. Board is traversed twice per drag.
**Fix:** Remove the pre-check. Wrap `_applyMatch(...)` in `try/catch InvalidMatchException`.

---

## Warning

### 4. Score persisted before board — inconsistent state on crash
**File:** `lib/game/presentation/cubit/game_cubit.dart:106-108`
`addToScore` is awaited before `saveBoard`. A crash between the two leaves points recorded for a pair that's still active.
**Fix:** Reorder — `saveBoard` first, then `addToScore`.

### 5. Magic literal `9` in `UiConstants.boardWidth` instead of `GameConstants.columnCount`
**File:** `lib/shared/constants/ui_constants.dart:5`
```dart
// current
static const double boardWidth = cellSize * 9;
// fix
static const double boardWidth = cellSize * GameConstants.columnCount;
```

### 6. `GameRepositoryImpl` reads from `ScoreRecords` table
**File:** `lib/game/data/repositories/game_repository_impl.dart:124-128`
`loadCurrentStage`/`saveCurrentStage` query the scoring schema, coupling the two data layers.
**Fix:** Move stage persistence to its own table, or delegate to `ScoreRepositoryImpl` and remove these methods from `GameRepository`.

### 7. Entire board widget rebuilds on every drag-update pointer event
**File:** `lib/game/presentation/widgets/game_board_widget.dart:101-130`
`BlocBuilder` rebuilds all 63+ visible cells on every pointer move.
**Fix:** Use `BlocSelector` or two separate builders — one for static board state, one for drag/hint state.

### 8. `onLongPressCancel` passes `Offset.zero` to `onDragEnded` — silently submits match to cell (0,0)
**File:** `lib/game/presentation/widgets/game_cell_widget.dart:47`
Cancel routes through `onDragEnded(Offset.zero)`, which passes `_hitTest` and attempts a match against cell (0,0).
**Fix:** Expose a dedicated `onDragCancelled` callback wired to `cubit.cancelDrag()`.

### 9. Missing `mounted` guard before `showDialog`
**File:** `lib/game/presentation/pages/game_page.dart:29`
`_showStageCompleteDialog` stores the outer `context` in a closure; if the widget unmounts, the stale context is used.
**Fix:** Add `if (!mounted) return;` at the top of `_showStageCompleteDialog`.

### 10. `isGameOver` is a redundant alias for `isExhausted`
**File:** `lib/game/domain/entities/game_board.dart:54`
Both exist with identical semantics. Callers will use either inconsistently.
**Fix:** Delete `isGameOver`; use `isExhausted` everywhere.

### 11. `loadGame()` calls `_gameRepository.createBoard()` directly (will need updating after #2)
**File:** `lib/game/presentation/cubit/game_cubit.dart:41-63`
Once `CreateBoard` use case exists, the cubit must call it rather than the repository.
**Note:** This is a follow-on fix to Critical #2, not independent.

---

## Style

### 12. Named constants exist but magic numbers are used in bar widgets
- `top_bar.dart:17` — `height: 50` → `UiConstants.topBarHeight`
- `bottom_bar.dart:25` — `height: 60` → `UiConstants.bottomBarHeight`

### 13. Inline `Color(0xFFDDDDDD)` duplicated in two widgets
- `top_bar.dart:20`, `bottom_bar.dart:28`
- **Fix:** Add `static const Color barBorderColor = Color(0xFFDDDDDD);` to `UiConstants`.

### 14. Magic font size `18` in `game_cell_widget.dart:71`
**Fix:** Add `static const double cellFontSize = 18.0;` to `UiConstants`.

### 15. Unusual import path in `calculate_score.dart:2`
`'../.././../shared/constants/game_constants.dart'` → `'../../../shared/constants/game_constants.dart'`

---

## Suggested Fix Order

| Priority | Item | Reason |
|---|---|---|
| 1 | #8 — drag cancel bug | Silently submits wrong match in production |
| 2 | #4 — score before board | Data loss on crash |
| 3 | #1 — dead CalculateScore | Formula divergence time-bomb |
| 4 | #3 — redundant validation in cubit | Double traversal, brittle coupling |
| 5 | #9 — mounted guard | Potential stale-context crash |
| 6 | #2 + #11 — CreateBoard use case | Testability, architecture |
| 7 | #5, #6 — constants & data coupling | Cleanliness |
| 8 | #7 — board rebuild on drag | Performance |
| 9 | #10 — isGameOver alias | API clarity |
| 10 | #12–#15 — style | Polish |
