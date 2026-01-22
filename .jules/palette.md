## 2024-05-22 - Async UI Feedback Patterns
**Learning:** Users lack confidence in async actions (like login) when the UI remains static. Adding a simple loading spinner inside the button, coupled with disabling the button, provides immediate and reassuring feedback.
**Action:** Always implement a boolean `isLoading` state for async buttons. Disable the button and replace the label with a `CircularProgressIndicator` during the operation.

## 2024-05-22 - Keyboard Navigation Accessibility
**Learning:** Default text fields break the natural flow of form filling on mobile devices. Users expect the "Next" key to jump to the next field and "Done" to submit the form.
**Action:** Explicitly set `textInputAction: TextInputAction.next` for intermediate fields and `textInputAction: TextInputAction.done` (plus `onSubmitted` callback) for the final field in every form. Add `autofillHints` for standard fields like email/password.
