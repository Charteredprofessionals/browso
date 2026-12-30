<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Config
-->

# Configuration and Environment

## [FACT] Build/runtime variables

| Name | Purpose | Where Used | Required | Default | Breakage |
|---|---|---|---|---|---|
| `MADIFY_DATA` | Override profile base directory | `src/store.rs` | No | `%LOCALAPPDATA%\Madify` or Store/portable location | Wrong location isolates or loses data |
| `MADIFY_ARGS` | Extra WebView2 launch arguments | `src/engine.rs` | No | Empty | Experimental WebView2 behavior |
| `MADIFY_PRATINJAU` | Scene preview directory | `src/scene.rs` | No | Unset | Preview test tool disabled |
| `MADIFY_UJI_UPDATE` | Test update API/prefix | `src/update.rs` | No | Unset | Production source used |
| `CARGO_TARGET_DIR` | Override build target directory | `build.ps1` | No | `target/` | Build paths/scripts can miss outputs |
| `CARGO_HOME` | Cargo cache/remap prefix | `build.ps1` | No | `$HOME\.cargo` | Debug-path remapping only |
| `LOCALAPPDATA` | Default data directory | `src/store.rs`, `src/media.rs` | Windows provides | `.` fallback | Wrong profile location |
| `USERPROFILE` | Downloads fallback | `src/media.rs` | Windows provides | `.` fallback | Wrong fallback download directory |
| `SystemRoot` | Windows System32 tools | `src/crx.rs`, `src/blocker.rs`, `src/gfx.rs` | Windows provides | Fails to use fallback tools | TAR/filters/gfx may fail |

## [FACT] Cloudflare variables

| Name | Purpose | Required | Secret |
|---|---|---|---|
| `GOOGLE_CLIENT_ID` | Public Google OAuth client ID | Yes | No |
| `GOOGLE_CLIENT_SECRET` | Google OAuth secret | Yes | Yes |
| `TOKEN_URL` | Optional token endpoint override | No | No |
| `LIMIT` | Cloudflare rate-limit binding | No | No |

`GOOGLE_CLIENT_SECRET` is deployed with `npx wrangler secret put GOOGLE_CLIENT_SECRET`; never put it in `google.json`, source, logs, or build output.

## [FACT] Feature settings

Search `store::Settings` for the exact persisted feature flags. Critical examples: `adblock`, `drive_sync`, `updates`, `no_notes`, `ram_cache`, `no_gpu`, `web_dark`, `ask_dl`, `burn_min`, `mem_limit`.
