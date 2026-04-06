# Math Puzzle Game — Project Context

## Project Overview

A Flutter mobile number-matching puzzle game for iOS. The player is presented with a 9-column grid of numbers (1–9) and must clear the board by finding and removing valid pairs. The game has no lose condition — the focus is on accumulating points across an infinite stage progression.

## Game Rules

### Grid
- Fixed 9 columns. Rows total 9 initially, growing as rounds are added.
- Only the top N rows are filled at the start of a stage (stage 1 = 2 filled rows, stage 2 = 3, etc.).
- Numbers are 1–9 only (0 is not used).

### Matching
A pair can be removed if both conditions are met:

**Match types (either qualifies):**
- The two numbers are equal (e.g. 4 and 4)
- The two numbers sum to 10 (e.g. 3 and 7)

**Valid spatial patterns (all apply to both match types):**
1. **Horizontal adjacent** — side by side in the same row
2. **Row-wrap** — last cell of row N and first cell of row N+1
3. **Vertical** — same column, no non-greyed cells between them
4. **Diagonal (1:1 only)** — strict diagonal (±1 col per row), no non-greyed cells between them

Removed pairs become greyed-out: still visible but ignored for pattern blocking.

### Rounds
- When no valid pairs remain and numbers are still on the board, the player may start a new round.
- A round appends new rows: count the remaining (non-greyed) numbers, generate that many random numbers (1–9), and fill them left-to-right into new rows at the bottom. Add extra blank rows as visual padding (5 extra).
- Maximum **5 rounds** per game. The round count is shown on the "+" button.

### Stages
- A stage is complete when all numbers are removed.
- If 5 rounds are exhausted without clearing the board, the game ends — the player stays on the current stage and resumes from that state next session.
- Points accumulated during an incomplete stage are kept.
- Stage number is displayed at the top.

### Scoring
- Base: **10 points** per removed pair.
- Multiplier based on row distance:
  - Same row: ×1 (no bonus)
  - Adjacent rows (row-wrap counts): ×2
  - 1 row between them: ×3
  - 2 rows between them: ×4
  - N rows between them: ×(2+N)
- Points accumulate across all stages and sessions until the player manually resets.

## Tech Stack

| Concern | Choice |
|---|---|
| Framework | Flutter (latest stable) |
| Language | Dart |
| Platform | iOS primary; Android/Web later |
| State management | Bloc / Cubit |
| Persistence | Local only (no backend) |

## Architecture

Clean Architecture, organized by feature:

```
lib/
  game/
    domain/         # Entities (GameBoard, GameCell), use cases, repository interfaces
    data/           # Repository implementations, local storage
    presentation/   # GameCubit, GameState, board widgets, pages
  scoring/
    domain/
    data/
    presentation/
  shared/           # Shared widgets, constants, theme
```

**Rules:**
- `domain/` is pure Dart — zero Flutter or package dependencies.
- Use cases encapsulate all game logic (e.g. `FindValidPairs`, `ApplyMatch`, `AddRound`, `CalculateScore`).
- `data/` implements domain repository interfaces.
- `presentation/` depends on domain only, never on data directly.
- State objects are immutable — use `copyWith`.

## Testing

- **Unit tests**: all domain use cases and entities (match detection, scoring, round/stage transitions).
- **Widget tests**: key UI components (game board, bottom bar, score display).
- Test structure mirrors `lib/` under `test/`.

## Code Conventions

- Strong typing throughout — no `dynamic`, avoid `var` where the type is non-obvious.
- Immutable models with `copyWith`.
- Named parameters for constructors with more than 2 parameters.
- No magic numbers — define named constants in a `constants.dart`.
- Follow standard Dart/Flutter naming: `lowerCamelCase` for variables/methods, `UpperCamelCase` for classes, `snake_case` for files.

## Development

### Prerequisites
```bash
flutter doctor        # verify Flutter is set up correctly
flutter pub get       # install dependencies
```

### Run on iOS Simulator
```bash
flutter run           # picks the default simulator, or prompts if multiple
flutter run -d "iPhone 16"   # target a specific simulator by name
```

### Run on Your Personal iPhone (no App Store required)
1. Connect your iPhone via USB.
2. Open `ios/Runner.xcworkspace` in Xcode.
3. Under *Signing & Capabilities → Team*, select **Personal Team** (shows as "Your Name (Personal)"). If your Apple ID is also a member of a company developer account, both teams will appear in the dropdown — always pick Personal Team for this project. Personal Team is fully isolated; company admins cannot see it.
4. Select your device as the build target and press Run (⌘R).
5. On first install, go to *iPhone Settings → General → VPN & Device Management* and trust your developer certificate.

> **Note:** Free Apple ID certificates expire every 7 days. Re-open Xcode and re-run to re-sign when it expires. A paid Apple Developer account ($99/year) gives 1-year certificates if the re-signing becomes annoying.

After the first Xcode install, you can also use the CLI:
```bash
flutter run -d <your-device-udid>   # find UDID via: flutter devices
```

### Run Tests
```bash
flutter test                        # all tests
flutter test test/game/             # specific folder
flutter test --coverage             # with coverage report
```

### Verify Generated Code is Correct
1. **Run unit tests** — every use case and entity should have tests; a passing suite is the primary verification signal.
2. **Run on simulator** — manually exercise the scenario described in the task (e.g. tap a valid pair and confirm it greys out, check the score updates).
3. **Check edge cases from the spec** — for match detection especially, test the boundary cases: row-wrap pairs, diagonal with one greyed cell in between (should match), diagonal with one active cell in between (should not match).
4. If something looks wrong, `flutter analyze` catches type errors and lint issues before running.

### Git

This project uses git for version control. Commit after each meaningful unit of work (a completed feature, bug fix, or phase).

**Commit messages:**
- Use imperative mood: "Add scoring logic" not "Added scoring logic"
- Be specific: describe what changed and why if non-obvious
- Format: `<short summary>\n\n<optional body for context>`
- Always append the co-author trailer:
  ```
  Co-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>
  ```

**Branching:**
- `main` is the stable branch — all current work happens here until the project grows enough to warrant feature branches
- If experimenting with a risky change, create a branch first: `git checkout -b feature/<name>`

**Common commands:**
```bash
git status                  # see what's changed
git diff                    # review unstaged changes
git add <file>              # stage specific files (avoid git add -A)
git commit -m "..."         # commit staged changes
git log --oneline           # review recent history
```

**When to commit:**
- After completing a phase or feature (e.g. all domain use cases done and tests pass)
- After fixing a bug
- Before starting a risky refactor (so you have a clean rollback point)
- Never commit generated files (`*.g.dart`) — they are in `.gitignore`
- Plans in `plans/` are committed — they are project documentation

### Known Gotchas

- **Drift name conflicts**: Drift generates data classes named after table names (e.g. `GameCell`, `GameSession`). These clash with domain entities of the same name. Fix: import the domain file with an alias — `import '../../domain/entities/game_cell.dart' as domain;` — and reference as `domain.GameCell`.
- **Build runner**: Always use `dart run build_runner build --delete-conflicting-outputs`. The `--delete-conflicting-outputs` flag is required in practice to avoid stale file errors.
- **Test databases**: Use `AppDatabase.forTesting(NativeDatabase.memory())` for widget/integration tests. The `forTesting` constructor accepts a `QueryExecutor` directly, bypassing the on-disk setup.
- **Dart 3.10 dot-shorthand syntax**: The `analyzer` bundled with `build_runner` lags behind the SDK. Keep `main.dart` using standard constructor syntax to avoid build_runner warnings.
- **`withOpacity` deprecated**: Use `.withValues(alpha: x)` instead of `.withOpacity(x)` in Flutter 3.38+.
- **Drift upsert with non-PK unique columns**: `insertOnConflictUpdate` generates `ON CONFLICT("id") DO UPDATE`. If the conflict fires on a *different* unique column (e.g. `stage_number`), SQLite throws a constraint error instead of updating. Fix: fetch the existing row first and include its `id` (`Value(existing.id)`) in the companion — without it, Drift targets the wrong conflict column.
- **`freezed` in the domain layer**: All domain entities and value objects use `freezed_annotation` for `copyWith`, `==`, and `hashCode`. This technically violates the "domain is pure Dart" rule, but is an accepted project-wide exception — `freezed` is treated as infrastructure, not a feature dependency. Do not introduce other third-party packages into `domain/` without a similar deliberate decision.

## Working With This Codebase

- The user is an experienced software engineer (20 yrs, strong TypeScript/Vue/React background) but new to Flutter/Dart. **Explain Flutter-specific patterns and idioms when introducing them** — draw analogies to React/Vue where helpful.
- For rule clarifications, refer to `game-specification.md`.
- Don't add features, abstractions, or error handling beyond what is explicitly asked.
- Prefer explicit over clever.

## Plans

Store all implementation plans in the `plans/` directory. Plan file names must be descriptive and versioned: `<topic>-v<N>.md` (e.g. `game-domain-layer-v1.md`, `drift-persistence-v2.md`). Never use generic names like `implementation-plan.md`. Increment the version number when replacing or significantly revising an existing plan.
