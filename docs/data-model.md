<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Data Model

## [FACT] Profile storage

| File | Struct/Shape | Purpose |
|---|---|---|
| `pengaturan.json` | `store::Settings` | Browser settings |
| `bookmark.json` | `Vec<store::Bookmark>` | Bookmarks/folders |
| `riwayat.json` | `Vec<store::Visit>` | Recent history, max 5000 |
| `sesi.json` | `store::Session` | Tabs, active tab, groups |
| `place.json` | `store::Place` | Window position |
| `akun-token` | DPAPI-protected refresh token bytes | Google sync credential |
| `sync.json` | `sync::Marker` | Remote timestamp and local hash |
| `google.json` | Google installed-app OAuth config | Optional user OAuth client |

Base data location: `MADIFY_DATA`, Store `LocalState/Packages/...`, portable `data/` beside executable, otherwise `%LOCALAPPDATA%\Madify`. The Browso rebrand deliberately retains the Madify data path and legacy executable names to preserve existing profiles. Named profiles are under `profiles/<clean-name>/`.

## [FACT] Core entities

```mermaid
erDiagram
  SETTINGS ||--o{ SEARCH : defines
  SETTINGS ||--o{ NOTE_ORIGIN : allows
  SETTINGS ||--o{ AWAKE_SITE : excludes
  PROFILE ||--o{ BOOKMARK : contains
  PROFILE ||--o{ VISIT : contains
  PROFILE ||--|| SESSION : has
  SESSION ||--o{ SAVED_TAB : contains
  SESSION ||--o{ TAB_GROUP : contains
  PROFILE ||--o| ACCOUNT : syncs
  PROFILE {
    path data_dir
  }
  SESSION {
    int active
  }
  SAVED_TAB {
    string url
    string title
    bool pinned
    int group
  }
  TAB_GROUP {
    int color
    string name
    bool collapsed
  }
```

## [FACT] Relationships and constraints

- Profile names are sanitized to alphanumerics, spaces, `-`, `_`, maximum 40 characters.
- Folder names exist only as long as bookmarks inside them exist.
- History is capped at 5000 entries.
- A bookmark is uniquely merged remotely by URL; a history row is deduplicated by `(time, url)`.
- Private mode does not load/save sync tokens or markers.
- Session/window/download state is not synchronized.
- Local media URLs opened in a normal profile can be stored with saved tabs in `sesi.json`; private/Ember tabs are excluded. Playback position and playlists are not persisted.
- The remote sync file contains only `bookmark.json`, `pengaturan.json`, and `riwayat.json`.

## [FACT] Migration and corruption rules

- `store::load` deserializes JSON with `serde`; parse failure renames the original to `.rusak` and returns `None`.
- `store::save` writes `.tmp`, then renames it over the target.
- New fields should be added with `serde(default)` or compatibility behavior to preserve old JSON.
- No SQL migration framework is present. Chromium/WebView2 owns browser-profile internals.
