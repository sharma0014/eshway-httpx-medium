# Merge URL query parameters when `params` is provided

## Problem brief
HTTPX allows passing query parameters both inline in the URL string (for example `"https://example.com/search?lang=en"`) and separately via a `params` argument.

Currently, when a URL already contains a query string and additional `params` are provided, the resulting request URL drops the existing query parameters. This is surprising and inconsistent with common client expectations.

Your task is to update HTTPX so that query parameters from the URL and from `params` are merged deterministically.

## Requirements
- When constructing a URL with both an existing query string and `params`, the final URL must include *both* sets of parameters.
- If the same key is present in both the existing query string and `params`, the value(s) provided via `params` must take precedence.
- Passing an empty `params` value (for example `{}` or an empty string) must be treated as a no-op and must not remove any existing query parameters already present in the URL.
- The behavior must apply consistently to both:
  - `httpx.URL(..., params=...)`
  - `httpx.Request(..., params=...)` (and anything that delegates to the same URL construction behavior)

## Examples
- URL: `"http://example.com/path?c=3"`, params: `{ "a": "1" }` → query contains `c=3` and `a=1`.
- URL: `"http://example.com/path?a=old&c=3"`, params: `{ "a": "new" }` → query contains `a=new` and `c=3`.

## Constraints
- The change must be deterministic and must not rely on external network calls.
- Keep the change localized and consistent with existing repository patterns.
