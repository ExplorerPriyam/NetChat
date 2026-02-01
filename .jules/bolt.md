## 2024-05-22 - Flutter Pub Lock Churn
**Learning:** Running `flutter test` in an environment with a newer Flutter SDK than the project's lockfile can cause massive churn in `pubspec.lock` and platform files (e.g., `linux/`).
**Action:** Always revert `pubspec.lock` and platform generated files before submitting if they were not intentionally modified.
