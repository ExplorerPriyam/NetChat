## 2026-02-05 - N+1 Query Anti-Pattern in ListView
**Learning:** `Homepage.dart` used `FutureBuilder` inside `ListView.builder` to fetch user details for each chat room. This creates an N+1 query problem, flooding the network and Firestore with redundant requests on every scroll or rebuild.
**Action:** Implement a simple in-memory cache (like in `FirebaseHelper`) to store fetched data with a TTL. Avoid `FutureBuilder` inside lists for network calls whenever possible; prefetched data or streams are better.
