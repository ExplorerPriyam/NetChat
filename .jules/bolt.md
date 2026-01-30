# Bolt's Journal

## 2024-05-23 - Flutter Caching Patterns
**Learning:** `FutureBuilder` inside `ListView.builder` creates severe N+1 request issues with Firestore. Simple static in-memory caching in helper classes (like `FirebaseHelper`) is a highly effective, low-complexity solution.
**Action:** Always check `ListView` for `FutureBuilder` or network calls. Suggest static map caching for immutable or slowly changing data (like user profiles).

## 2024-05-23 - Flutter Environment Side Effects
**Learning:** Running `flutter analyze` or `flutter test` can silently update `pubspec.lock` and platform build files (e.g., `linux/flutter/generated_plugin_registrant.cc`), which should not be committed unless dependencies are intentionally changed.
**Action:** Always revert `pubspec.lock` and generated platform files after verification if no dependencies were added.
