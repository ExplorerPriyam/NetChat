## 2024-05-22 - Missing Keyboard Accessibility in Forms
**Learning:** Form fields in this app (`Login.dart`) lacked `textInputAction` and `autofillHints`, forcing users to manually dismiss keyboard or tap next field.
**Action:** Always check `textInputAction` (next/done) and `onSubmitted` when reviewing form screens.
