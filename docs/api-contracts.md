<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# API Contracts

## [FACT] OAuth helper

| Method & Path | Auth Scope | Request Shape | Response Shape | Error Format |
|---|---|---|---|---|
| `POST /token` | Cloudflare worker secret; public caller | `application/x-www-form-urlencoded` | Google access/refresh/expiry/type/scope fields | JSON `{ "error": "..." }` |
| Any other path | None | No body contract | 404 JSON | `{ "error": "not_found" }` |

`POST /token` accepts only:
- `authorization_code`: loopback redirect `http://127.0.0.1:<port>`, code, 43-128-character PKCE verifier.
- `refresh_token`: non-empty refresh token.

Known consumer: `src/google.rs`.

## [FACT] Worker status codes

| Code | Meaning |
|---|---|
| 400 | Invalid request or disallowed fields |
| 404 | Unknown path |
| 405 | Wrong HTTP method |
| 413 | Body exceeds 8192 bytes |
| 429 | Rate limit exceeded |
| 503 | OAuth environment configuration missing |
| 502 | Google OAuth unreachable |
| Google 4xx/5xx | Forwarded status; body normalized to error name |

## [FACT] Google integration

- Authorization and user info endpoints are fixed in `src/google.rs`.
- User's access token is used once to fetch profile and is not persisted.
- Refresh token is DPAPI-protected locally.
- Drive API use is implemented in `src/sync.rs`; exact endpoints should be re-verified in code before contract changes.

## [FACT] GitHub update contract

`GET https://api.github.com/repos/Charteredprofessionals/browso/releases/latest`

Required fields: `tag_name`, `assets[].name == Madify-Setup.exe`, `assets[].browser_download_url`, `assets[].digest == sha256:<hex>`. Releases may also publish the same bytes as `Browso-Setup.exe` for direct user downloads; the legacy asset must remain available for existing installed updaters.

The in-app updater requires the `Madify-Setup.exe` compatibility asset and downloads it from `https://github.com/Charteredprofessionals/browso/releases/download/`. It verifies the asset's SHA-256 digest before writing the installer.
