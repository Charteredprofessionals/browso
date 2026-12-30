<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8 (source); b59265e (release/docs)
Source of Truth: Code
-->

# Architecture

## [FACT] Stack

| Component | Evidence |
|---|---|
| Language | Rust edition 2021; main package `madify` and workspace package `madify-setup` |
| Native UI | Win32 API and GDI+, via `windows = 0.62` |
| Web engine | Microsoft WebView2/Chromium via `webview2-com = 0.39` |
| HTTP | WinHTTP |
| Storage | JSON files plus the WebView2/Chromium profile and Windows DPAPI |
| Installer | Native Rust executable in `setup/` |
| OAuth helper | JavaScript Cloudflare Worker in `server/src/index.js` |
| Hosting/build | GitHub Actions on `windows-latest`; Cloudflare Worker |

Sources: `Cargo.toml`, `src/main.rs`, `src/engine.rs`, `setup/`, `server/wrangler.jsonc`, `.github/workflows/build.yml`.

## [FACT] Components

- `src/main.rs`: process entry point, single-instance mutex, Win32 window creation, top-level message loop.
- `src/app.rs`: application state, event queue, tab lifecycle, settings, UI coordination.
- `src/store.rs`: JSON persistence, profile paths, DPAPI, defaults.
- `src/engine.rs`: WebView2 controllers and navigation/events.
- `src/ui.rs`, `src/gfx.rs`, `src/scene.rs`: own-drawn UI and wallpaper.
- `src/blocker.rs`, `src/shell.rs`, `src/crx.rs`, `src/ext.rs`: ad blocking, browser history/import, extensions.
- `src/dl.rs`, `src/media.rs`: downloads and media capture.
- Local media playback uses the native picker in `src/main.rs`, opens a file URL through `src/app.rs`, and relies on the existing WebView2 media controls.
- `src/google.rs`, `src/sync.rs`: OAuth/Google Drive sync.
- `src/update.rs`: GitHub release discovery and digest-verified installer download.
- `setup/`: install, update, silent operation, uninstall.
- `server/`: OAuth token helper; no application data persisted.

## [FACT] Runtime topology

```mermaid
flowchart LR
  U[User] --> W[Browso Win32 shell]
  W --> A[App state and event queue]
  A --> E[WebView2 Chromium controllers]
  A --> J[JSON profile data]
  A --> DP[DPAPI refresh token]
  A --> G[Google OAuth/Drive]
  G --> CW[Cloudflare token helper]
  CW --> GO[Google OAuth APIs]
  A --> GH[GitHub Releases API]
  E --> WEB[External websites]
```

## [FACT] Cross-cutting behavior

- Application events enter `QUEUE` and are handled serially by `drain`; modal menus/dialogs run after `APP` is released.
- The Win32 UI thread owns window/UI state and WebView2 interactions. Background tasks report results through channels and posted window messages.
- Data files are written through temporary `.tmp` files and rename/swap.
- Corrupt JSON is renamed to `*.rusak`; it is not silently overwritten.
- Private mode uses a separate process path and excludes sync/token persistence.
- WebView2 controllers are created only when a website is opened.

## [UNKNOWN] Deployment

- Production regions and availability objectives are not declared in the repository.
- Monitoring, backup infrastructure, and escalation contacts are not declared.
