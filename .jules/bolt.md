## 2024-05-23 - Environment Induced Churn
**Learning:** Running `flutter` commands (like analyze or test) in an environment newer than the project's lockfile causes significant updates to `pubspec.lock` and platform-specific generated files (e.g., `linux/flutter/generated_plugin_registrant.cc`). This noise can mask actual changes and violate "no breaking changes" or "no config changes" rules.
**Action:** Always check `git status` after running validation commands and revert `pubspec.lock` and platform files if the task was not to upgrade the environment.
