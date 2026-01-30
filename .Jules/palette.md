## 2024-05-23 - Async Loading State Gap
**Learning:** Critical user actions (Login) lacked visual feedback, leading to uncertainty and potential double-submissions.
**Action:** Standardize `isLoading` state management in all async action handlers to provide immediate visual feedback.

## 2024-05-23 - Input Configuration Missing
**Learning:** Found text fields missing standard mobile input configurations (keyboard type, action buttons), hindering accessibility.
**Action:** Audit all form inputs for `keyboardType`, `textInputAction`, and `AutofillHints` to improve mobile usability and accessibility.
