# Bolt's Journal

## 2024-05-23 - N+1 Query in ListView
**Learning:** The application was performing an N+1 query in `Homepage.dart` by fetching `UserModel` inside a `FutureBuilder` for every item in `ListView.builder`.
**Action:** Implemented a simple static in-memory cache in `FirebaseHelper` to store `UserModel` by UID. This prevents redundant network requests for the same user (e.g., in a chat list or when scrolling). Also added cache invalidation on profile update.
