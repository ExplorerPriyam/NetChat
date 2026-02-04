## 2024-05-23 - [In-Memory Caching for N+1 Queries]
**Learning:** N+1 queries in `ListView.builder` (via `FutureBuilder`) can be mitigated by simple in-memory caching. Testing static fetching logic is difficult; refactoring to use a static `Function` variable (`fetchUserFunction`) enables easy mocking without external dependencies.
**Action:** When optimizing static helpers, refactor them to allow dependency injection for testing. Always check `pubspec.lock` for unintended changes after running tests in a different environment.
