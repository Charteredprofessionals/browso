<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Invariants and Gotchas

## [FACT] System invariants

- Every normal profile process has one Windows mutex based on the profile data directory; private mode bypasses it.
- Application events must be serialized through `QUEUE`/`drain`; do not borrow `APP` recursively.
- Modal menus/dialogs must be invoked after releasing the `APP` mutable borrow.
- JSON state writes use temp-file plus rename; a damaged file must become `<name>.json.rusak`, not be silently replaced.
- `HISTORY_MAX` is 5000; sync merges must retain only the latest entries.
- Private mode must not load or save the refresh token/sync marker.
- OAuth refresh tokens and Google client secrets must not be present in build artifacts or worker logs.
- The OAuth worker accepts only loopback redirect URIs and the two allowlisted grant types.
- Downloaded installer bytes must match the GitHub release SHA-256 before disk write.
- Portable mode stores browser data in `data/` beside `Madify.exe`.
- Named profiles must remain isolated under sanitized, case-collision-safe directory names.

## [FACT] Fragile zones

| Zone | Why fragile | Read first |
|---|---|---|
| `src/app.rs::drain` and modal event handling | Thread-local RefCell and modal reentrancy | `app.rs`, `main.rs` |
| `src/store.rs::save/load` | Atomic rename behavior and compatibility with older JSON | `store.rs` tests |
| `src/sync.rs` merge functions | Data loss/conflict and device-local setting exclusions | `sync.rs` |
| `src/google.rs` loopback OAuth | PKCE, redirect validation, Windows networking | `google.rs`, `server/` |
| `src/engine.rs` controller callbacks | COM lifecycle and tab/thread ordering | `engine.rs`, `app.rs` |
| `src/crx.rs` manifest adaptation | Extension behavior and repeated reload idempotency | `crx.rs` tests |
| `setup/src/work.rs` | Running process, silent install/update, temp executable | setup code/build |
| `src/passwords.rs::add` | Engine must be closed; SQL and AES-GCM format are Chromium-specific | `passwords.rs` tests |
| `src/media.rs::settle/claim/target_dir` | Avoid overwriting existing files and temporary `.part` cleanup | `media.rs` tests |
| `src/note.rs::plain/xml` | Toast XML must sanitize control/markup characters | `note.rs`, Windows notification smoke |

## [FACT] Notable past fixes

The changelog records:
- 1.1.1: a long-standing ad-script bug was fixed.
- 1.1.3: downloads, extension installation, back/mouse behavior, and bookmark import were fixed.
- 1.2.1: bookmark Chrome account-import and top-edge tab behavior were fixed.
- 1.2.2: menus at scaling, private-window Google sign-in messaging, and window interaction were fixed.
- 1.2.3: middle-click tabs, bookmark performance, pinned tabs, scripts, and download status were fixed.

Exact implementation commits are [UNKNOWN] beyond release commit history in `CHANGELOG.md` and source git history.
