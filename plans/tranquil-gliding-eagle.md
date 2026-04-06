# Documentation Updates: Game Spec and CLAUDE.md Gotchas

## Context

Discovered during the first live testing session. Two pieces of knowledge need to be captured in project docs to prevent future confusion.

## Changes

### 1. `game-specification.md` — clarify add round behavior

The current text is ambiguous:
> "That many random numbers are generated and appended left-to-right into new rows at the bottom. If rows are missing, they are added plus 5 blank rows for visual padding."

Replace with explicit wording:
- New numbers fill the **next free row** — the first row after the last row that contains any non-null cell (active or greyed)
- If the existing empty rows are enough to hold the new cells plus 5 padding rows, no new rows are added
- Otherwise extend the board just enough so that at least 5 blank rows exist after the last filled row

### 2. `CLAUDE.md` Known Gotchas — Drift upsert with non-PK unique columns

Add entry:
> **Drift upsert with non-PK unique columns**: `insertOnConflictUpdate` generates `ON CONFLICT("id") DO UPDATE`. If the conflict fires on a *different* unique column (e.g. `stage_number`), SQLite throws a constraint error instead of updating. Fix: fetch the existing row first and include its `id` (`Value(existing.id)`) in the companion. Without the `id`, Drift targets the wrong conflict column.

## Files to modify

- `game-specification.md` (root)
- `CLAUDE.md` (root)
