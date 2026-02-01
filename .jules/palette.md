## 2026-02-01 - Async Loading State Pattern
**Learning:** `Login.dart` lacked visual feedback for async operations, leading to user confusion and potential double-submissions.
**Action:** Use a local `isLoading` state variable. In `ElevatedButton`, conditionally swap `child` Text with a `SizedBox` containing a white `CircularProgressIndicator` (stroke width 2) and disable the button (`onPressed: null`) to prevent interaction. Ensure `mounted` checks are present before state updates.
