<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Dependencies

## [FACT] Key Rust dependencies

| Package/Service | Version | Used For | Upgrade Risk | Where Imported |
|---|---|---|---|---|
| `serde` | 1.x | JSON persistence/config | Low/medium; schema compatibility | `src/store.rs` and many modules |
| `serde_json` | 1.x | JSON parsing | Low/medium | application-wide |
| `webview2-com` | 0.39 | WebView2 COM integration | High: engine/control APIs | `src/engine.rs`, `src/app.rs` |
| `windows` | 0.62 | Win32/DPAPI/WebView2 support | High: ABI/feature flags | application and setup |
| `winresource` | 0.1 | Windows executable resources | Medium | `build.rs`, setup build |

## [FACT] External runtimes/services

| Package/Service | Version/Model | Used For | Upgrade Risk |
|---|---|---|---|
| Microsoft WebView2 Runtime | System/runtime-provided | Page rendering | High |
| Windows 10/11 | 64-bit | Native desktop host | Medium/high |
| Rust stable/MSVC | CI `rustup default stable` | Build | Medium |
| GitHub Actions | `checkout@v4`, attest `@v2` | Build/attestation | Medium |
| Cloudflare Workers | `compatibility_date 2026-12-01` | OAuth helper | Medium |

## [FACT] Policy

Pinned/locked Rust versions are resolved through `Cargo.lock`. CVE policy is [UNKNOWN]. Do not upgrade `windows`, `webview2-com`, or WebView2 assumptions without Windows UI, download, notification, and OAuth tests.
