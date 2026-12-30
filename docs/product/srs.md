<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Software Requirements Specification

## [FACT] Functional requirements

| ID | Requirement | Status | Evidence |
|---|---|---|---|
| FR-001 | Start one normal window per profile data folder | Implemented | `src/main.rs` |
| FR-002 | Create and switch named profiles | Implemented | `src/store.rs`, `src/app.rs` |
| FR-003 | Persist settings, bookmarks, history, and session | Implemented | `src/store.rs` |
| FR-004 | Render web pages through WebView2 | Implemented | `src/engine.rs` |
| FR-005 | Filter ads/tracker pages and stop scam/popups | Partial | `src/blocker.rs` |
| FR-006 | Import/export browser data and passwords | Implemented | `src/shell.rs`, `src/passwords.rs` |
| FR-007 | Optionally sync selected state to Google Drive | Implemented | `src/sync.rs` |
| FR-008 | Discover and download SHA-verified updates | Implemented | `src/update.rs` |
| FR-009 | Install, reload, and remove extensions | Implemented | `src/crx.rs`, `src/ext.rs` |
| FR-010 | Install/uninstall/update without admin rights | Partial | `setup/src/work.rs` |
| FR-011 | Open a user-selected local media file and play it in a browser tab | Implemented; Windows validation pending | `src/main.rs`, `src/app.rs`, WebView2 |
| FR-012 | Pause, resume, and cancel all active downloads from the downloads page | Implemented; Windows validation pending | `src/dl.rs`, `src/ui.rs` |

## [FACT] Non-functional requirements

| ID | Requirement | Status | Evidence |
|---|---|---|---|
| NFR-001 | Run on 64-bit Windows 10/11 | Implemented | README, package metadata |
| NFR-002 | Native Rust UI and WebView2 rendering | Implemented | source layout |
| NFR-003 | Protect refresh token with DPAPI | Implemented | `src/store.rs` |
| NFR-004 | Keep Google secret out of app/build | Implemented | `src/google.rs`, `server/` |
| NFR-005 | Preserve data on damaged JSON | Implemented | `src/store.rs` |
| NFR-006 | Limit sync/history data | Implemented | `HISTORY_MAX`, sync merge |
| NFR-007 | Verify update digest | Implemented | `src/update.rs` |
| NFR-008 | Accessibility/i18n/browser support depth | Unverified | README/asset evidence but no formal SLAs |
| NFR-009 | Keep existing Madify profile data and update paths usable after the Browso rebrand | Implemented by retaining legacy paths; upgrade smoke test pending | `src/store.rs`, `setup/src/work.rs` |
