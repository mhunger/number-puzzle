---
name: flutter-review
description: This skill should be used after generating or modifying any Dart or Flutter code. Triggers when .dart files have just been created or changed, when the user asks to "review flutter code", "check dart quality", or "audit the code".
version: 1.0.0
context: fork
agent: flutter-review
---

Review the Dart/Flutter files that were just created or modified.

Fetch current best practices before reviewing. Check all quality dimensions:
Clean Architecture compliance, Bloc/Cubit patterns, Dart idioms, Flutter widget patterns, and code style.

Files to review: $ARGUMENTS
