<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Risk Register

| Risk Description | Likelihood | Impact | Code Evidence | Current Mitigation | Owner |
|---|---|---|---|---|---|
| WebView2 runtime unavailable/outdated | Medium | Browser pages fail | `src/engine.rs` | Runtime requirement/error handling | [UNKNOWN] |
| OAuth secret or worker outage | Low/medium | Sign-in/sync unavailable | `server/`, `src/google.rs` | Secret helper, 503, rate limit | [UNKNOWN] |
| Sync conflict loses or merges wrong data | Medium | User data corruption | `src/sync.rs` | Timestamp/hash/merge heuristics | [UNKNOWN] |
| Profile JSON corruption | Low/medium | Local settings/history loss | `src/store.rs::load/save` | `.rusak` backup/temp rename | [UNKNOWN] |
| Malicious or mismatched update installer | Low | System compromise | `src/update.rs` | SHA-256 + GitHub prefix | [UNKNOWN] |
| Browser database/schema change breaks imports | Medium | Import failure | `src/shell.rs`, `src/passwords.rs` | Dynamic SQLite queries/import tests | [UNKNOWN] |
| Monolithic app event/COM bug | Medium | Window/tab/crash | `app.rs`, `main.rs`, `engine.rs` | Serialized event queue | [UNKNOWN] |
| Worker DDoS/rate abuse | Medium | OAuth service outage | Cloudflare limit binding | 30/IP/minute | [UNKNOWN] |
| Vendor lock-in | Medium | Migration cost | WebView2/Google/Cloudflare/GitHub | External code boundaries; no fallback declared | [UNKNOWN] |

## [FACT] SPOFs

- WebView2 is the only page rendering engine.
- Cloudflare Worker is the sole helper for Madify's shipped OAuth secret flow.
- GitHub Releases is the update source.
