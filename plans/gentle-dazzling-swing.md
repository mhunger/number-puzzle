# GameBoard Cleanup — Review Fixes

## Context

A code review of `lib/game/domain/entities/game_board.dart` identified several issues:
- `activeCount()` is a method when every other computed property is a getter — naming inconsistency
- Index arithmetic `row * columnCount + col` is duplicated in `apply_match.dart`, leaking internal `GameBoard` knowledge
- `canAddRound`/`isExhausted` have a silent API gap: neither is true when the board is cleared, misleading callers who check `!canAddRound` to infer "game over"
- `columnCount` and `maxRounds` can silently diverge from `GameConstants` if constructed incorrectly
- `freezed_annotation` in `domain/` is a third-party dependency, violating the "domain is pure Dart" rule — but since every domain entity uses it, it's a pragmatic infrastructure exception that should be explicitly documented rather than removed
- Minor: two separate `if` bounds checks in `cellAt` can be one

## Changes

### 1. `lib/game/domain/entities/game_board.dart`

**a) Convert `activeCount()` to a getter**
```dart
// Before
int activeCount() => cells.whereType<GameCell>().where((c) => c.isActive).length;

// After
int get activeCount => cells.whereType<GameCell>().where((c) => c.isActive).length;
```

**b) Add `indexFor` helper (encapsulates flat-array arithmetic)**
```dart
int indexFor(CellPosition position) =>
    position.row * columnCount + position.col;
```

**c) Use combined bounds check in `cellAt`**
```dart
GameCell? cellAt(CellPosition position) {
  if (position.row < 0 || position.row >= totalRowCount ||
      position.col < 0 || position.col >= columnCount) return null;
  return cells[indexFor(position)];
}
```

**d) Add `isGameOver` getter with explanatory comment**
```dart
/// True when all rounds are used and cells remain (player failed the stage).
/// Note: [isCleared] takes precedence — a cleared board is never "game over".
/// During normal play, both [isGameOver] and [isCleared] are false.
bool get isGameOver => isExhausted;
```

**e) Add constructor assertions**
```dart
// After the const GameBoard._(); line, add a factory or use the freezed
// @Assert annotation (freezed supports this natively):
@Assert('columnCount == GameConstants.columnCount',
    'columnCount must equal GameConstants.columnCount')
@Assert('maxRounds == GameConstants.maxRoundsPerStage',
    'maxRounds must equal GameConstants.maxRoundsPerStage')
```
> Note: Freezed supports `@Assert(...)` annotations on the factory constructor. Add them alongside the field declarations.

### 2. `lib/game/domain/use_cases/apply_match.dart`

Replace the two raw index calculations with `board.indexFor(...)`:
```dart
// Before
final int indexA = pair.first.row * board.columnCount + pair.first.col;
final int indexB = pair.second.row * board.columnCount + pair.second.col;

// After
final int indexA = board.indexFor(pair.first);
final int indexB = board.indexFor(pair.second);
```

### 3. `lib/game/domain/use_cases/add_round.dart`

Update the one `activeCount()` call to use the getter:
```dart
// Before
final int activeCount = board.activeCount();

// After
final int activeCount = board.activeCount;
```

### 4. `CLAUDE.md`

In the **Known Gotchas** section, add an entry documenting the `freezed` exception:

```markdown
- **`freezed` in the domain layer**: All domain entities and value objects use `freezed_annotation`
  for `copyWith`, `==`, and `hashCode`. This technically violates the "domain is pure Dart" rule,
  but is an accepted project-wide exception — `freezed` is treated as infrastructure, not a feature
  dependency. Do not introduce other third-party packages into `domain/` without a similar deliberate
  decision.
```

## Files to Modify

| File | Change |
|---|---|
| `lib/game/domain/entities/game_board.dart` | Getter rename, `indexFor`, combined bounds check, `isGameOver`, `@Assert` annotations |
| `lib/game/domain/use_cases/apply_match.dart` | Use `board.indexFor(...)` |
| `lib/game/domain/use_cases/add_round.dart` | `board.activeCount` (no parens) |
| `CLAUDE.md` | Document freezed exception |

## Not Changing

- Removing `freezed_annotation` from domain — it's used in all 6 domain files; removing it is a large refactor with no behavioural benefit. Documenting it is the right call.
- `columnCount`/`maxRounds` removal from the constructor — downstream code (`add_round.dart`, `find_valid_pairs.dart`) reads these from the board instance. The assertions provide the safety net without breaking the existing API.

## Verification

1. Run `flutter analyze` — should report zero issues
2. Run `flutter test` — all existing tests should pass with no changes needed (callers of `activeCount()` in tests will need the `()` removed if any exist)
3. Manually check: `board.activeCount` (no parens) compiles in `add_round.dart`
4. Manually check: `board.indexFor(pair.first)` compiles and returns the same value as the old inline formula
