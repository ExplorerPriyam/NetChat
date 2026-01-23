# Bolt's Journal

## 2026-01-23 - [N+1 Query in ListView]
**Learning:** `ListView.builder` combined with `FutureBuilder` for each item creates a severe N+1 problem with Firestore, as each scroll triggers new reads.
**Action:** Always implement a caching layer (like `FirebaseHelper` static cache) for data fetched within list items, or pre-fetch data.
