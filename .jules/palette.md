## 2024-05-23 - Login Form UX Patterns
**Learning:** Standard Flutter TextFields lack keyboard accessibility by default. Explicitly setting `TextInputAction` (next/done) and wiring `onSubmitted` is crucial for a smooth mobile experience.
**Action:** Always audit form inputs for `textInputAction` and `autofillHints`.

## 2024-05-23 - Async Loading State in Navigation
**Learning:** When an async operation leads to `Navigator.pushReplacement`, resetting the local `isLoading` state on success is unnecessary and can cause errors if the widget disposes. However, strict error handling must reset it to prevent "stuck" UI.
**Action:** Use `try/catch` blocks where the `catch` explicitly resets loading state (checking `mounted`), while the success path handles navigation.
