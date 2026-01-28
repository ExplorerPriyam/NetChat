## 2026-01-28 - Async Loading Patterns
**Learning:** `ElevatedButton` in Flutter requires manual state management for loading feedback. A consistent pattern of `isLoading` state, disabled `onPressed`, and `CircularProgressIndicator` (sized to fit) prevents double-submissions and improves perceived performance.
**Action:** Adopt a standard "AsyncButton" wrapper or consistently apply the `isLoading` check and spinner replacement in future UI implementations.
