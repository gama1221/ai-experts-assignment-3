What was the bug?

When `Client.request(..., api=True)` ran with `self.oauth2_token` set to a plain `dict` (e.g. `{"access_token": "stale", "expires_at": 0}`) the code did not refresh the token. As a result the Authorization header was not set for API requests.

Why did it happen?

The code only refreshed the token when `oauth2_token` was `None` or an instance of `OAuth2Token` that was expired. It never checked dict-shaped tokens for expiry, so dict tokens were treated as valid even when expired.

Why does the fix solve it?

The fix adds a minimal check: if `oauth2_token` is a `dict` and its `expires_at` timestamp is <= current UTC timestamp, we call `refresh_oauth2()` (same as other cases). This ensures dict tokens are refreshed when expired and the `Authorization` header is then set from the renewed `OAuth2Token`.

One realistic case / edge case tests still don’t cover

We don't cover dict tokens with non-integer or missing `expires_at` formats (e.g. ISO strings). A realistic next test would validate behavior when a dict contains an ISO timestamp for `expires_at` or when `expires_at` is absent or non-numeric.
