# Palette's Journal

This document tracks critical UX and accessibility learnings for the project.

## 2024-05-22 - Async Action Feedback
**Learning:** Users lack immediate feedback during asynchronous operations (like login), leading to uncertainty and potential multiple submissions.
**Action:** Always implement a loading state (e.g., spinner, disabled button) for any async action > 300ms.
