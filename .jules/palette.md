## 2024-05-24 - Async Button Feedback & Navigation
**Learning:** Users lack visibility during async auth operations in simple `setState` implementations. Missing keyboard navigation (Next/Done) disrupts flow on mobile.
**Action:** Always wrap async actions with a `try-finally` block to reset loading state, use `mounted` checks, and set `textInputAction` on inputs.
