# Palette's Journal

## 2024-05-22 - Accessibility in Forms
**Learning:** Forms in `Login.dart` and `Signup.dart` rely on basic `TextField` widgets without `autofillHints` or keyboard navigation (`textInputAction`, `onSubmitted`). This forces users to manually dismiss the keyboard or tab awkwardly.
**Action:** When touching form screens, always check for and add `AutofillHints` and `TextInputAction` chains to create a seamless keyboard flow.
