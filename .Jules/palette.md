## 2024-05-22 - Login Form Accessibility & Feedback
**Learning:** The login form lacked basic accessibility features (keyboard actions, input types) and visual feedback (loading state), which are critical for smooth interaction.
**Action:** Always check `textInputAction` and `onSubmitted` for forms. Implement `isLoading` state for all async buttons using the standard `CircularProgressIndicator` pattern.
