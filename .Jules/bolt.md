
## 2026-02-03 - [Dependency Compatibility]
**Learning:** The `archive` package version 3.3.7 causes build failures on newer Dart environments (missing `UnmodifiableUint8ListView`).
**Action:** Use `dependency_overrides` for `archive: ^3.6.1` locally to run tests, but do not commit this configuration change unless explicitly authorized to upgrade the environment.
