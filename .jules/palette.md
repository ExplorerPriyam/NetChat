## 2024-05-22 - Async Button States
**Learning:** Common pattern of `ElevatedButton` triggering async logic (Firebase) without loading feedback or disabled state, leading to potential double-submissions and poor UX.
**Action:** Always wrap async handlers in `isLoading` state, disable button, and show `CircularProgressIndicator`. Ensure `mounted` checks after await.
