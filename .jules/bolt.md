## 2024-05-22 - FirebaseHelper Caching and Build Fixes
**Learning:** `FirebaseHelper` lacked caching, causing N+1 Firestore reads in `Homepage`. Implemented static cache with 5-min TTL.
**Learning:** Project had build incompatibility with `archive` package requiring `dependency_overrides` in `pubspec.yaml`.
**Learning:** `flutter analyze` triggers unwanted changes in `linux/flutter/` generated files; these must be reverted.
**Action:** Always check and revert auto-generated platform files after running flutter commands.
