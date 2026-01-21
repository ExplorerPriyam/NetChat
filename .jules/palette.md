## 2024-05-23 - Missing Async Feedback Pattern
**Learning:** The application relies heavily on asynchronous operations (Firebase Auth, Firestore) but consistently lacks visual feedback (loading states) during these operations. This leads to uncertain user states and potential for repeated inputs.
**Action:** systematically identify async entry points (Login, Signup, Profile Updates) and implement a standardized loading state pattern (e.g., button spinner or overlay).
