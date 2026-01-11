## 2024-05-23 - Async State Management in Flutter
**Learning:** When managing loading states (`isLoading`) for async operations that involve navigation (like `Navigator.push`), it is critical to use `mounted` checks before calling `setState`. If the widget is disposed (e.g., replaced by a new route), calling `setState` throws an error.
**Action:** Always wrap `setState` calls in `if (mounted)` checks after an `await`, and ensure loading indicators are reset in both success (if not navigating away) and error paths using `try-catch-finally` or explicit resets.
