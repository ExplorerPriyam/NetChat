## 2026-02-05 - N+1 Query Mitigation via Static Cache
**Learning:** `Homepage.dart` uses `FutureBuilder` inside `ListView.builder` for user profiles, causing N+1 Firestore reads.
**Action:** Implemented static `_userCache` in `FirebaseHelper` to cache `UserModel` lookups. Ensure `clearCache()` is called on logout.
