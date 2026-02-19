This submission is based on a real issue in `encode/httpx` about query parameters being dropped when both the URL and the `params` argument include query items.

- Repo: https://github.com/encode/httpx
- Issue: https://github.com/encode/httpx/issues/3621

**Why this is Medium**
- The change is small in surface area but requires careful handling of URL parsing/normalization and parameter precedence.
- The solution must be deterministic and avoid regressions (especially around empty `params` and overriding keys).
- It exercises reading and following existing architecture (URL parsing, `QueryParams` immutability) rather than introducing new APIs.

**Classification rationale**
- Language: Python (primary repo language)
- Category: Bug Fix (incorrect behavior vs expected client behavior)
- Difficulty: Medium (1–2 modules touched, but correctness requires attention to edge cases)
