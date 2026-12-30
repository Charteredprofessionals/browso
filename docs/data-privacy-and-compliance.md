<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Data Privacy and Compliance

## [FACT] Sensitive data inventory

| Table/Location | Column/Field | Sensitivity | Behavior |
|---|---|---|---|
| `bookmark.json` | URLs/title/folder | User browsing data | Local; optionally Google Drive sync |
| `riwayat.json` | URLs/title/time | User browsing data | Local; capped at 5000; optionally sync |
| `pengaturan.json` | Preferences, download folder, origins, custom searches | Potential user configuration | Local; selectively sync |
| `sesi.json` | Open URLs/titles | User session data | Local; not sync |
| `akun-token` | Google refresh token | Secret credential | DPAPI-protected; deleted on sign-out |
| WebView2 profile | Cookies/sign-in state/cache | Account/session data | Local profile; private windows separate |
| Password import store | Imported login secrets | High | Refer to `src/passwords.rs` implementation |
| Worker memory | OAuth exchange fields | Credential-adjacent | No storage/logging declared |

## [FACT] Redaction and retention

- Worker does not store or log exchange data.
- Private tabs close history/cookies for configured Ember duration.
- Normal history retains latest 5000 entries.
- Sign-out removes refresh token and sync marker; the remote Drive file is left alone.
- Damaged JSON is renamed, not deleted.

## [UNKNOWN] Compliance

GDPR, HIPAA, SOC 2, PCI applicability, retention schedule, hard-delete behavior, data-subject request process, and legal basis are not declared.
