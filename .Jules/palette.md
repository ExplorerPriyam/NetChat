## 2024-05-22 - Async Safety in Login
**Learning:** `Login.dart` (and potentially other screens) performs async operations without checking `if (!mounted)` before using `context` (e.g., `ScaffoldMessenger`, `Navigator`). This causes runtime errors if the user leaves the screen during the operation.
**Action:** Always add `if (!mounted) return;` after `await` calls in `StatefulWidget` methods before updating state or using context.
