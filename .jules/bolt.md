## 2024-05-22 - Firestore N+1 Optimization
**Learning:** `ListView.builder` combined with `FutureBuilder` fetching Firestore documents creates severe N+1 read issues.
**Action:** Implement static in-memory caching with TTL (e.g., 5 mins) for immutable-ish data like User Profiles to drastically reduce reads and improve scroll performance.

## 2024-05-22 - Flutter Test Side Effects
**Learning:** Running `flutter test` or `flutter pub get` can unintentionally modify platform-specific generated files (e.g., in `linux/` or `windows/`) and `pubspec.lock`.
**Action:** Always verify `git status` and revert unintentional platform file changes before submitting PRs to avoid "works on my machine" dependency issues.
