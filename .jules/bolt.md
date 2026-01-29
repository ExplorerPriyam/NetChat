## 2024-05-23 - [Pre-existing Broken Tests]
**Learning:** The default `test/widget_test.dart` fails because it references `MyApp` while the main app class is named `Myapp` (case sensitivity). Also `flutter_lints` configuration is broken due to `analysis_options.yaml` referencing a missing file or `pubspec.yaml` dependency issues.
**Action:** When running tests, target specific test files (e.g., `flutter test test/my_new_test.dart`) to verify changes, as the full suite is currently broken. Be aware of `Myapp` vs `MyApp` naming convention in this codebase.
