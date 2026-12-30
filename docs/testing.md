<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Testing

## [FACT] Test organization

- Rust unit tests are embedded in modules with `#[cfg(test)]` and run through Cargo.
- Update tests are in `src/update_test.rs`.
- Worker tests are `server/test.mjs`.
- `build.ps1 -Test` runs `cargo test -p madify`, builds release binaries, installer, and portable package.
- There is no visible E2E browser automation suite.

## [FACT] Critical test areas

| Area | Evidence |
|---|---|
| Settings JSON compatibility/corruption | `src/store.rs` tests |
| CRX/folder extension adaptation | `src/crx.rs` tests |
| OAuth PKCE loopback and HTTP validation | `src/google.rs` tests |
| Worker allowlist/rate-limit/error behavior | `server/test.mjs` |
| Update source/digest behavior | `src/update_test.rs` |
| Password CSV/DPAPI-adjacent behavior | `src/passwords.rs` tests |
| Media probe/mux and download files | `src/media.rs`, `src/dl.rs` tests |
| Player shortcut/path handling | `src/keys.rs`, `src/store.rs` |
| Bulk download action visibility | `src/dl.rs` |
| Browser data imports | `src/shell.rs`, `src/passwords.rs` tests |
| Language completeness | README says tests check all keys; verify implementation under `src/lang.rs` |

## [FACT] Commands

```powershell
.\build.ps1 -Test
cargo test -p madify
node server/test.mjs
cargo test -p madify-setup
```

Windows smoke checks for the Browso feature slice:

- `Ctrl+O` opens supported audio/video files; direct media URLs play where WebView2 codecs permit.
- Pause/resume/cancel-all controls affect only active downloads and leave per-item actions available.
- Browso 1.3.0 updates an existing Madify installation without moving profile or portable data.

## [UNKNOWN] Coverage

Code coverage thresholds and CI-required test counts are not declared.
