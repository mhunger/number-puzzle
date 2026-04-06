# Flutter Review Skill — Implementation Plan

## Context

The user wants a Claude Code skill that automatically reviews generated Flutter/Dart code for quality. The skill must launch a **subagent** (via the `Agent` tool) to do the actual review — keeping the main agent's context window small. The subagent fetches up-to-date best practices from the web and reviews the code across all quality dimensions. The skill triggers via Claude's description-based auto-invocation when Flutter/Dart code is generated.

## Architecture

```
Main Claude (small context)
  └─ detects Dart files were just generated
  └─ invokes flutter-review skill
       └─ skill instructs main Claude to spawn a general-purpose subagent
            └─ subagent: fetches web resources + reads changed files + produces review report
            └─ report returned to main conversation
```

---

## File to Create

**`/Users/michaelhunger/development/math-game/.claude/skills/flutter-review/SKILL.md`**

### Frontmatter
```yaml
---
name: flutter-review
description: This skill should be used after generating or modifying any Dart or Flutter code. Use it to review the changed code for Clean Architecture compliance, Bloc/Cubit patterns, Dart idioms, Flutter widget patterns, and general code style/quality issues.
---
```

### Body — what the skill instructs Claude to do

The skill body tells the **main Claude** to:

1. Collect the list of Dart files that were just created or modified (from context)
2. Launch a **`general-purpose` subagent** via the `Agent` tool with:
   - A comprehensive prompt that includes:
     - The list of file paths to review
     - Instructions to **WebFetch** these authoritative resources first:
       - `https://dart.dev/effective-dart/style`
       - `https://dart.dev/effective-dart/usage`
       - `https://dart.dev/effective-dart/design`
       - `https://docs.flutter.dev/perf/best-practices`
       - `https://docs.flutter.dev/app-architecture/guide`
     - Review dimensions to check:
       - **Clean Architecture**: domain purity (no Flutter/package imports in `domain/`), layer separation (presentation never imports data directly), use cases own all logic
       - **Bloc/Cubit**: immutable state + `copyWith`, no business logic in widgets, naming conventions, no UI side-effects in cubits
       - **Dart idioms**: no `dynamic`, no ambiguous `var`, `const` constructors, named params for 3+ params, no magic numbers, correct casing conventions
       - **Flutter widget patterns**: `const` widgets, widget decomposition, no heavy logic in `build()`, correct `BuildContext` usage
       - **Code style**: unused imports, meaningful names, file naming (snake_case), adherence to `flutter_lints` rules
     - Output format:
       - Group by severity: **Critical** (arch violations, bugs) → **Warning** (bad patterns) → **Style** (nits)
       - Each issue: `file:line — what's wrong — why it matters — suggested fix`
       - Final one-liner: "X critical, Y warnings, Z style issues"
3. The subagent returns its report; the main Claude displays it in the conversation

### Key instruction to main Claude in skill body
> "Do not perform the review yourself. Use the Agent tool to spawn a general-purpose subagent. Pass it the file paths and the full review prompt described below. This keeps your context window clean."

---

## No other files modified

- No hook changes needed
- No changes to `CLAUDE.md` or `settings.json`

---

## Verification

1. Create the skill file, then ask Claude to generate a new Flutter feature (e.g. a new cubit)
2. Claude should auto-invoke the flutter-review skill after writing the dart files
3. A subagent should launch, fetch the web resources, read the files, and return a structured review
4. Confirm the review is displayed in the main conversation without bloating the main context
