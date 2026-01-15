## 2024-03-24 - Async Loading States in Flutter
**Learning:** Preventing "UI flash" (resetting loading state right before navigation) is crucial for perceived performance. In Flutter, if you set `isLoading = false` immediately before `Navigator.pushReplacement`, the button might briefly revert to its original state before the screen changes. It's often smoother to leave `isLoading = true` when navigation is inevitable.
**Action:** When implementing loading states that end in navigation (especially `pushReplacement` or `pop`), consider skipping the state reset on the success path.

## 2024-03-24 - Keyboard Navigation
**Learning:** `TextInputAction.next` and `onSubmitted` are trivial to add but massive for usability. Users often expect the "Enter" key to submit forms, especially on login screens.
**Action:** Always check `TextInputAction` and `onSubmitted` on form fields.
