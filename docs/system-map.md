<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# System Map

## [FACT] Mermaid dependency map

```mermaid
flowchart TB
  main[src/main.rs] --> app[src/app.rs]
  main --> store[src/store.rs]
  app --> engine[src/engine.rs]
  app --> ui[src/ui.rs]
  app --> store
  app --> google[src/google.rs]
  app --> sync[src/sync.rs]
  app --> update[src/update.rs]
  app --> dl[src/dl.rs]
  app --> media[src/media.rs]
  app --> crx[src/crx.rs]
  app --> blocker[src/blocker.rs]
  app --> shell[src/shell.rs]
  engine --> WebView2
  store --> JSON
  store --> DPAPI
  google --> Worker[Cloudflare Worker]
  Worker --> GoogleOAuth[Google OAuth]
  sync --> Drive[Google Drive appDataFolder]
  update --> GitHub
```

## [FACT] Module table

| Path | Responsibility | Depends On | Depended On By |
|---|---|---|---|
| `src/main.rs` | Process and window lifecycle | `store`, `app`, Win32 | OS entry point |
| `src/app.rs` | Central state/event queue/tabs | `store`, `engine`, `ui`, integrations | `main.rs` |
| `src/store.rs` | Profiles/settings/persistence/DPAPI | Windows APIs, JSON | Most modules |
| `src/engine.rs` | WebView2 lifecycle/navigation | WebView2 | `app.rs` |
| `src/dl.rs` | Download events/storage | WinHTTP/WebView2 | `app.rs` |
| `src/crx.rs`, `src/ext.rs` | CRX and folder extension management | Chromium manifests/WebView2 | `app.rs` |
| `src/blocker.rs` | Filter-list/blocking setup | local assets/network | `engine.rs` |
| `src/shell.rs` | Browser/import/registry helpers | SQLite DLL, filesystem | `app.rs` |
| `src/google.rs` | OAuth login client | WinHTTP, local config/Worker | `app.rs`, `sync.rs` |
| `src/sync.rs` | Drive synchronization | OAuth, JSON | `app.rs` |
| `src/update.rs` | Release checking/download | GitHub API, WinHTTP | `app.rs` |
| `setup/` | Install/update/uninstall | built `Madify.exe` | Build pipeline |
| `server/` | Secret-bearing OAuth exchange | Cloudflare Runtime | Google OAuth |

## [FACT] Entry points

- Browser: `src/main.rs::main`.
- Installer/setup: `setup/src/main.rs::main`.
- OAuth worker: `server/src/index.js` default `fetch`.
- Build: `build.ps1`.
- CI: `.github/workflows/build.yml`.

## [FACT] External touchpoints

GitHub Releases API, Google OAuth, Google Drive, Google Translate, EasyList/EasyPrivacy filter sources, Chrome Web Store, websites loaded by WebView2, Windows notification APIs, Microsoft WebView2 Runtime.
