<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Security

## [FACT] Authentication

- Google OAuth 2.0 desktop flow with PKCE.
- Authorization opens the default browser and uses a local loopback listener.
- Refresh tokens are encrypted with Windows DPAPI.
- Private mode bypasses normal mutex/token/sync persistence.

## [FACT] Authorization/trust boundaries

- OAuth worker is the trust boundary for the Google client secret.
- Worker allowlists only authorization-code and refresh-token grants.
- Loopback redirect URI must match `http://127.0.0.1:<port>`.
- Worker replaces the caller's OAuth client fields with configured server fields.

## [FACT] Secrets

- Never ship `google.json`, Google client secret, refresh token, or worker secret into executable/build artifacts.
- Worker secret is configured by Wrangler.
- Public client ID is not secret.

## [FACT] Input and network controls

- Worker caps request body at 8192 bytes and applies IP rate limit 30/minute.
- Worker emits `X-Content-Type-Options: nosniff`, `Cache-Control: no-store`.
- Update downloads accept only GitHub release URLs and verify SHA-256.
- Profile names are sanitized.
- Sensitive request fields are allowlisted/normalized.

## [FACT] Vulnerability reporting

Use the private GitHub advisory mechanism documented in `SECURITY.md`. Fixes apply to latest release; WebView2 vulnerabilities are reported/fixed by Microsoft.

## [UNKNOWN]

CSP details, formal CORS policy, rotation schedule, penetration tests, CVE policy, and compliance certification are not present.
