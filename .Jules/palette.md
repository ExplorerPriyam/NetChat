## 2024-05-22 - Manual Form Handling Pattern
**Learning:** This app avoids `Form` widgets in favor of manual `TextEditingController` management. This requires manual implementation of `TextInputAction` chaining (next/done) and explicit validation checks.
**Action:** When enhancing forms in this repo, always manually verify keyboard focus flow (`onSubmitted`, `textInputAction`) as it's not handled automatically.
