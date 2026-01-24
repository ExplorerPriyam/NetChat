# Palette's Journal

## 2026-01-24 - Async Button Feedback
**Learning:** The "Login" screen lacked immediate visual feedback during network requests, creating a perception of unresponsiveness. Using a simple state-based loading indicator inside the button not only prevents double-submission but significantly improves the "feel" of the app.
**Action:** For all primary action buttons involving network calls, implement a local `isLoading` state that disables the button and replaces the text with a `CircularProgressIndicator` (white, small stroke).
