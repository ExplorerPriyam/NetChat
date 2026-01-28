## 2024-05-22 - N+1 Queries in Flutter ListView
**Learning:** `ListView.builder` combined with `FutureBuilder` inside items creates a severe N+1 query problem, as scrolling triggers re-fetches.
**Action:** Use a static in-memory cache (like `FirebaseHelper._userCache`) for immutable or slowly-changing data fetched by ID to prevent repeated network calls.
