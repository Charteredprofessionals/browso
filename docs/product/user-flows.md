<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# User Flows

## [FACT] Sign-in and optional sync

1. User enables sync/sign-in in settings.
2. `src/google.rs` opens default browser with PKCE loopback.
3. Worker exchanges code and adds client secret.
4. Refresh token is DPAPI-protected in profile.
5. `src/sync.rs` merges/pushes selected JSON.

Compliance-critical: Google account and browsing data; verify policies externally.

## [FACT] Update

1. Settings or tick requests GitHub latest release.
2. `src/update.rs` validates tag/asset/digest.
3. Installer downloads to temp/update folder.
4. Setup `--update` replaces the current executable.

Revenue-critical: [UNKNOWN]. Security-critical.

## [FACT] Private/Ember tab

1. User creates private or Ember tab/window.
2. Private mode separates process/profile state.
3. Ember tab data/cookies/history burn after configured minutes.

Exact cookie/history burn implementation must be re-verified in `src/app.rs`, `src/engine.rs`, and `src/store.rs`.

## [FACT] Download

1. WebView2 reports a download.
2. `src/dl.rs` determines destination/ask behavior.
3. File writes and notification/status update.
4. File moved/deleted changes are reflected.
