## 2024-05-23 - [N+1 Firestore Reads in ListViews]
**Learning:** `ListView.builder` + `FutureBuilder` without caching is a guaranteed performance and cost killer in Flutter apps using Firestore. `FutureBuilder` re-executes its future on every rebuild if the future is created during build time, leading to massive N+1 read spikes.
**Action:** Always implement a static caching layer (like `FirebaseHelper`'s map cache) when fetching data for list items that doesn't change frequently. Even a simple Map with a timestamp is enough to save thousands of reads.
