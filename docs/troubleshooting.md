<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Troubleshooting

## [FACT] Diagnostic matrix

| Symptom / Error Signature | Likely Cause | Where to Look First | Fix / Mitigation |
|---|---|---|---|
| App says data folder cannot be created | `MADIFY_DATA`/profile permissions | `src/store.rs::base_dir`, `src/main.rs::main` | Verify Windows write permissions and override |
| Existing window not receiving URL | Profile mutex/tag mismatch or named profile | `src/main.rs::main`, `hand_over` | Verify `--profile` and mutex tag |
| WebView2 won't open/dies | Missing/outdated runtime or controller failure | `src/engine.rs`, `src/app.rs::Ev::EngineDied` | Inspect WebView2 runtime; rerun app |
| Sign-in unavailable/503 | Worker missing OAuth secrets/config | `server/src/index.js`, Wrangler | Set `GOOGLE_CLIENT_SECRET`/client vars |
| OAuth 400/429 | Invalid PKCE/loopback or rate limit | `src/google.rs`, `server/src/index.js` | Validate redirect, verifier, IP rate limit |
| Sync never completes/error | Refresh token, 180-second interval, Drive/merge failure | `src/sync.rs`, `akun-token`, `sync.json` | Sign out/in; verify Drive; preserve local data |
| Corrupt settings/bookmarks silently ignored | `.rusak` rename after JSON parse failure | `*.rusak` in data dir, `src/store.rs::load` | Restore valid JSON or report backup |
| Update not offered | Version/tag/release asset/digest mismatch | `src/update.rs::check/source` | Verify tag, asset name, digest |
| Installer SHA mismatch | Release/download tampering or bad digest | `src/update.rs::fetch` | Do not run file; re-download/rebuild |
| Download stuck/missing | Browser download event/filesystem | `src/dl.rs`, `src/app.rs`, downloads setting | Check chosen folder and file permissions |
| Extension doesn't install | CRX/manifest/adaptation failure | `src/crx.rs`, `src/ext.rs` | Reinstall; inspect manifest adaptation |
| Import from Chrome/Firefox missing entries | Browser database locked/schema/query mismatch | `src/shell.rs`, `src/passwords.rs` | Close source browser; retry; inspect SQLite |
| Build fails to find browser binary | Setup build must run after browser build | `setup/build.rs`, `build.ps1` | Run full build script, not setup alone |
| Portable data goes elsewhere | Portable `data/` missing or Store package detected | `src/store.rs::base_dir` | Place `data/` beside executable |

## [FACT] Reproduction

```powershell
.\build.ps1 -Test
cargo test -p madify
node server/test.mjs
Madify.exe --private
Madify.exe --profile="Test"
Madify.exe --private https://example.com
```

## [FACT] Logs and rollback

- Repository has no centralized application log framework. Diagnostic evidence comes from Win32 errors, UI status strings, test output, corrupt `.rusak` files, and Windows event/state.
- Worker `observability.enabled` is false.
- Revert a build by reinstalling a known setup or portable archive and restoring profile data; do not delete `data/` or `%LOCALAPPDATA%\Madify` unless the user explicitly wants profile loss.
- Installer rollback behavior is implemented in `setup/`; re-verify `setup/src/work.rs` before changing.

## [UNKNOWN] Product telemetry

Crash reporting, production log locations, dashboards, and alert contacts are not present.
