## 2024-05-22 - N+1 Query Problem in Lists
**Learning:** Using `FutureBuilder` inside a `ListView.builder` creates an N+1 query problem, where scrolling causes repeated, identical network requests. In this codebase, fetching user profiles for every chat item caused significant Firestore read overhead.
**Action:** Implement a static in-memory cache (like `_userCache` in `FirebaseHelper`) to store immutable or slowly-changing data. Always include a mechanism for cache invalidation (e.g., `clearCache`) and eviction (e.g., size limit) to prevent memory leaks and stale data.
