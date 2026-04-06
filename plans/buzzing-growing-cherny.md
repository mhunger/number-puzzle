# Fix: UNIQUE constraint failed on game_sessions.stage_number

## Context

`saveBoard` in the repository uses Drift's `insertOnConflictUpdate` to upsert game sessions. However, the companion passed to this method omits the `id` field. Drift's upsert generates SQL of the form `INSERT ... ON CONFLICT DO UPDATE SET ...`, which resolves conflicts based on the **primary key**. Since no `id` is supplied, SQLite sees every call as a brand-new insert. The UNIQUE constraint on `stage_number` then fires on the second `saveBoard` call for the same stage (e.g., the first match after loading a saved board, or after `advanceToNextStage`).

The error is intermittent because it only surfaces on the _second_ write for a given stage — the first write always succeeds.

## Root Cause

`lib/game/data/repositories/game_repository_impl.dart` lines 60–67:

```dart
final int sessionId = await _sessionDao.upsertSession(
  GameSessionsCompanion(
    // id is absent → Drift treats this as a new INSERT every time
    stageNumber: Value(board.stageNumber),
    totalRowCount: Value(board.totalRowCount),
    roundsUsed: Value(board.roundsUsed),
    lastSaved: Value(DateTime.now()),
  ),
);
```

## Fix

Inside `saveBoard`, look up the existing session for the board's stage before calling `upsertSession`. If one exists, include its `id` in the companion so Drift's upsert can resolve the conflict on the primary key and UPDATE the existing row. If none exists, omit `id` so a new row is inserted.

**File to modify:** `lib/game/data/repositories/game_repository_impl.dart`

Change `saveBoard` to:

```dart
@override
Future<void> saveBoard(GameBoard board) async {
  await _db.transaction(() async {
    final GameSession? existing = await _sessionDao.getByStage(board.stageNumber);

    final int sessionId = await _sessionDao.upsertSession(
      GameSessionsCompanion(
        id: existing != null ? Value(existing.id) : const Value.absent(),
        stageNumber: Value(board.stageNumber),
        totalRowCount: Value(board.totalRowCount),
        roundsUsed: Value(board.roundsUsed),
        lastSaved: Value(DateTime.now()),
      ),
    );

    // ... cell companions building and replaceAllCells unchanged
  });
}
```

The `getByStage` method already exists on `GameSessionDao` (line 12–14 of `game_session_dao.dart`) — no new DAO code needed.

## Verification

1. **Existing tests**: Run `flutter test test/game/` — all tests should still pass.
2. **Manual**: Launch the app, play a match (triggers first `saveBoard`), play another match (triggers the second `saveBoard` that previously crashed) — no error.
3. **Stage transition**: Complete a stage and advance — `advanceToNextStage` calls `clearBoard` then `saveBoard` with the new stage, which should now insert cleanly.
