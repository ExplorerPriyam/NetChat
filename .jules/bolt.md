## 2024-05-23 - [N+1 Mitigation via Caching]
**Learning:** `Homepage.dart` triggers N+1 `FutureBuilder` calls for chat participants. Since `StreamBuilder` drives the list, frequent updates could cause excessive reads.
**Action:** Implemented static in-memory caching in `FirebaseHelper`. This pattern is critical for this codebase's architecture where data is fetched individually in list items. Future optimizations should consider batch fetching or `Stream` joining if possible.
