## 2024-05-22 - Frontend N+1 Query in ListViews
**Learning:** Using `FutureBuilder` inside `ListView.builder` creates an N+1 query problem, fetching data for every item on every render/scroll.
**Action:** Use a service-level cache (like a static Map) for read-heavy, immutable-ish data (like user profiles) to debounce these requests.
