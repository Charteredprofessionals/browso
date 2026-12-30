<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Change Impact

| Change Area | Blast Radius | Files to Re-verify | Tests to Run |
|---|---|---|---|
| `src/store.rs` / settings schema | All persisted settings, sync, setup language detection | `store.rs`, `app.rs`, `ui.rs`, `sync.rs`, setup reads | `cargo test -p madify`; settings/sync tests |
| `src/app.rs` event/tab state | UI, tab close, navigation, downloads, extensions | `app.rs`, `main.rs`, `engine.rs`, `ui.rs` | Full `cargo test -p madify`; Windows smoke |
| `src/engine.rs` / WebView2 | Every web page, downloads, scripts, notifications | `engine.rs`, `app.rs`, `blocker.rs`, `dl.rs` | Web navigation/download/notif smoke |
| `src/ui.rs` | Every native page/menu/settings layout | `ui.rs`, `app.rs`, `lang.rs`, `store.rs` | UI/window/small-window/DPI smoke |
| `src/lang.rs` / `assets/lang.txt` | Every translated UI key | `lang.rs`, all UI call sites | `build.ps1 -Test`; key completeness test |
| `src/sync.rs` | Google Drive merge, settings, history, bookmarks | `sync.rs`, `store.rs`, `google.rs` | Multi-device sync smoke |
| `src/google.rs` | Sign-in, refresh, OAuth helper contract | `google.rs`, `sync.rs`, `server/src/index.js` | OAuth loopback/unit/server tests |
| `server/src/index.js` | All public sign-in and refresh | Worker, `google.rs`, Wrangler config | `node server/test.mjs` |
| `src/update.rs` / build | Release discovery, installer SHA | `update.rs`, `build.ps1`, workflow | update tests; attestation build |
| `setup/` | Install/update/uninstall | `setup/src/*`, `build.ps1` | Silent install/update/remove smoke |
| `build.ps1` / workflow | Release contents and provenance | build script/workflow | Tag build; verify artifacts |
| `src/crx.rs` / `src/ext.rs` | CRX/extension install/reload | both files, `engine.rs`, `app.rs` | CRX/folder/import/reload smoke |
| Download/media modules | Save, merge, notifications | `dl.rs`, `media.rs`, `note.rs`, `app.rs` | download/HLS/direct media smoke |
| Media playback and Browso branding | File picker, media tabs, product metadata and setup | `main.rs`, `app.rs`, `keys.rs`, `ui.rs`, `setup/`, `build.rs` | Rust tests/fmt; Windows file playback and upgrade smoke |
| `src/shell.rs` | Chromium/Firefox history and bookmarks import | `shell.rs`, `passwords.rs`, `app.rs` | Import fixture smoke |
| `src/passwords.rs` | CSV parsing and WebView2 login-store writes | `passwords.rs`, `crx.rs`, `store.rs`, `shell.rs` | password import unit tests; engine-off smoke |
| `src/note.rs` | Windows toast text/XML and click reporting | `note.rs`, `engine.rs`, `app.rs` | notification permission/click/file smoke |

## [FACT] High-coupling rules

- New `Settings` fields require backward-compatible deserialization and sync-device exclusions where appropriate.
- OAuth helper acceptance fields must remain synchronized with `src/google.rs`.
- Release download URL and SHA verification must remain synchronized with GitHub asset naming and build output.
- Profile directory changes affect app startup, sync, settings, installer language lookup, and portable behavior.
- Event changes in `app.rs` require re-verifying `main.rs` queue draining and modal borrow boundaries.

## [FACT] Exact verification commands

```powershell
.\build.ps1 -Test
cargo test -p madify
node server/test.mjs
cargo build --release -p madify
cargo build --release -p madify-setup
```
