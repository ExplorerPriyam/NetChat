## 2024-05-22 - Manual Form Validation & Async States
**Learning:** The app uses manual `if` checks for form validation instead of Flutter's `Form`/`validator` pattern, and lacks built-in loading states for async buttons.
**Action:** When touching forms, verify validation logic handles empty states and ensure async buttons have a visible loading state (e.g., `CircularProgressIndicator`) and are disabled during execution.
