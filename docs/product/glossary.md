<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Product Glossary

| Term | Code Identifier | Meaning |
|---|---|---|
| Profile | `profiles/<name>` / `data_dir_for` | Isolated browser state and settings |
| Bookmark | `store::Bookmark` / `bookmark.json` | URL/title/folder entry |
| Visit | `store::Visit` / `riwayat.json` | History row |
| Session | `store::Session` / `sesi.json` | Saved tabs, active tab, groups |
| Tab group | `store::Group` / `Session.groups` | Named/collapsed tab collection |
| Ember tab | `private` / `Burn`, `burn_min` | Private tab that closes itself |
| Private window | `--private` | Window with private state and no sync |
| Fire meter | `mem_limit`, memory UI | Live memory and memory-limit controls |
| Living Crater | `live_wall`, `src/scene.rs` | Dynamic start-page wallpaper |
| Ad blocker | `src/blocker.rs`, `Settings.adblock` | EasyList/EasyPrivacy and scam blocking |
| Sync | `src/sync.rs`, `drive_sync` | Optional Google Drive copy |
