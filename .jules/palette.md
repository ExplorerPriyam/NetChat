## 2024-05-22 - Manual State Management Pattern
**Learning:** The app uses manual boolean flags (e.g., `isLoading`) and manual `setState` calls for UI feedback instead of `FutureBuilder` or state management libraries in forms.
**Action:** When adding UX feedback, ensure to handle both success and error paths explicitly to reset state, and always check `mounted` before `setState`.
