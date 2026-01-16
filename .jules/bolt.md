## 2024-03-24 - N+1 Query in ListView FutureBuilder

**Learning:** Using `FutureBuilder` directly inside `ListView.builder` triggers a new network request for every list item build/rebuild, creating a massive N+1 query performance bottleneck. This is common in chat apps where each row fetches a user profile.

**Action:** Always implement a caching layer for data fetched in list items. A simple `static Map` cache for immutable-ish data (like user profiles) drastically reduces reads and improves scroll performance.
