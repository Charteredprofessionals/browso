<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Background Jobs and Integrations

| Name/Type | Trigger/Schedule | Owner Module | Idempotency Mechanism | Retry/Backoff | Failure Mode | Rate Limits |
|---|---|---|---|---|---|---|
| Google OAuth exchange | User sign-in/refresh | `src/google.rs`, `server/` | Authorization code/PKCE; refresh token | No explicit app retry | Sign-in/sync remains failed | Worker: 30/IP/minute |
| Google Drive sync | Every 180 seconds while enabled/signed in | `src/sync.rs` | Remote timestamp + local hash; merge logic | Mark failure, retry next interval | Sync status error; local data retained | [UNKNOWN] Google Drive quotas |
| Update check | Periodic app tick/settings | `src/update.rs` | Compare semantic versions and SHA-256 | No explicit exponential retry | Update notice omitted/download rejected | [UNKNOWN] GitHub API limits |
| Download worker | User starts download | `src/dl.rs` | Download operation identity | WebView2/download behavior | Download marked failed/missing | [UNKNOWN] |
| Media probe/merge | User requests media | `src/media.rs` | Job per tab/request | [UNKNOWN] | Error shown; partial temporary files possible | [UNKNOWN] |
| Translation request | User translation action | `src/translate.rs` | Request/response to UI thread | [UNKNOWN] | Original text preserved; translated text unavailable | [UNKNOWN] Google translation limits |
| Extension download/install | User action | `src/crx.rs`, `src/ext.rs` | Folder/extension identity; reload adapts manifest | [UNKNOWN] | Install/reload refused or reported | [UNKNOWN] Chrome Store limits |
| Wallpaper painting | Startup/settings/image change | `src/scene.rs` | Repaint result posted once | [UNKNOWN] | Wallpaper fallback/empty result | None |

## [FACT] Execution model

- The Win32 message loop and application state are event-driven on the UI thread; worker results return through channels and posted window messages.
- Work is launched by feature-specific `std::thread::spawn` call sites. No shared application worker pool or queue is present.
- Translation defines a four-job concurrency limit; media downloads are long-lived, individually cancellable jobs.
- The main thread must retain Win32, GDI, and WebView2 operations that depend on its window/COM ownership.
- No application latency benchmark or runtime performance telemetry was found in the source.

## [INFERRED] Workerization direction

- Record Windows startup, input-to-paint, idle CPU, and worker queue/service timings before changing scheduling.
- Consider a bounded executor for finite background tasks only after measurement; keep long-running downloads under explicit download concurrency/cancellation controls.
- Preserve existing message-queue delivery and private-profile boundaries when moving work.

## [FACT] Integration allowlist

- Google OAuth and Drive
- Google Translate
- GitHub Releases
- Chrome Web Store
- EasyList/EasyPrivacy
- Microsoft WebView2
- Windows notifications and WinHTTP

## [UNKNOWN] Server infrastructure

Worker deployment owner, quotas beyond configured rate limit, log retention, secret rotation, and incident escalation are not present in this repository.
