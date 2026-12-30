<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Product Requirements Document

## [FACT] Implemented feature matrix

| Feature | Inferred User Story | Code Location | Feature Flag | Status |
|---|---|---|---|---|
| Tabs/groups/pinning/private tabs | Organize and isolate browsing | `src/app.rs`, `src/store.rs` | `burn_min`, private args | Implemented |
| Web rendering | Load and interact with web pages | `src/engine.rs` | WebView2 | Implemented |
| Downloads | Download files/media | `src/dl.rs`, `src/media.rs` | `ask_dl`, `downloads` | Implemented |
| Ad/tracker blocker | Reduce ads and trackers | `src/blocker.rs` | `adblock` | Implemented |
| Encrypted DNS | Route DNS through configured provider | `src/engine.rs`, `src/ui.rs` | `dns`, `dns_own` | Implemented |
| Translation | Translate page/selected text | `src/translate.rs` | `tr_lang`, `tr_quick` | Implemented |
| Extensions | Install/manage Chrome extensions | `src/crx.rs`, `src/ext.rs` | None | Implemented |
| Profiles | Separate browser state | `src/store.rs`, `src/app.rs` | `--profile` | Implemented |
| Google sync | Copy selected data to user's Drive | `src/google.rs`, `src/sync.rs` | `drive_sync` | Implemented |
| Import/export | Migrate browser data/password CSV | `src/shell.rs`, `src/passwords.rs` | None | Implemented |
| Updates | Download verified installer | `src/update.rs` | `updates` | Implemented |
| Local media playback | Open a local audio/video file from the native picker in WebView2 | `src/main.rs`, `src/app.rs`, `src/engine.rs` | WebView2 | Implemented; Windows smoke test pending |
| Bulk download control | Pause, resume, or cancel active downloads together | `src/dl.rs`, `src/ui.rs` | None | Implemented; Windows smoke test pending |

## [FACT] Browso v1.3.0 scope

- Product-facing branding changes to Browso while legacy executable, installer, profile, and portable data paths remain compatible.
- Player support is intentionally limited to explicit local-file selection and direct media URLs handled by WebView2.
- Download-manager work adds bulk controls; durable restart recovery, parallel segmentation, and scheduling remain planned.

## [INFERRED] Personas

- General Windows desktop browser user
- Privacy-focused private/Ember-tab user
- Power user with profiles/groups/extensions/downloads

## [UNKNOWN] User personas and permissions

Roles and permission matrix beyond the local-user model are not defined.
