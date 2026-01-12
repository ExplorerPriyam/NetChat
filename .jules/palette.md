## 2024-05-23 - Async Loading States in Flutter
**Learning:** Flutter's state management for async operations requires careful handling of `mounted` checks and explicit state resetting in both success and error paths to prevent "stuck" loading indicators or runtime errors on unmounted widgets.
**Action:** Always wrap async UI updates in `if (mounted)` checks and ensure `isLoading` is reset in `finally` blocks or both `try` and `catch` blocks.
