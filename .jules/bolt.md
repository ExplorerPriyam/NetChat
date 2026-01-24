## 2026-05-20 - Build failure due to `archive` package
**Learning:** The project failed to build tests due to `archive` package incompatibility (missing `UnmodifiableUint8ListView` in newer Dart SDKs).
**Action:** Added `dependency_overrides` for `archive: ^3.6.1` in `pubspec.yaml` to force a compatible version without changing direct dependencies.
