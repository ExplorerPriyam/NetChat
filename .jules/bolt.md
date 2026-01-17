## 2023-10-27 - N+1 Query Bottleneck in Homepage
**Learning:** The `Homepage` uses `FutureBuilder` inside `ListView.builder` to fetch user details for each chat room. This triggers a Firestore read for every item on every render/scroll, causing massive read amplification (N+1 problem).
**Action:** When using `FutureBuilder` in a list, always ensure the Future is cached or the data is pre-fetched. For this app, implementing a static cache in the helper class is the quickest fix.
