<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Config
-->

# Development Setup

## [FACT] Prerequisites

- 64-bit Windows 10 or 11
- Rust stable with MSVC toolchain
- PowerShell
- Git
- Microsoft WebView2 Runtime

## [FACT] Setup and build

```powershell
git clone https://github.com/Charteredprofessionals/browso.git
cd browso
rustup default stable
.\build.ps1 -Test
```

Build output is in `dist\`.

## [FACT] Local services

- Browser: no local service required.
- Google sign-in: can use local `google.json` or the public Worker.
- Worker: Node test script only; Cloudflare Wrangler/secret setup is [UNKNOWN].

## [FACT] Test personas

No real test accounts are documented. Use a disposable Google account and dummy pages for sign-in/sync testing. Never commit `google.json` or refresh tokens.

## [UNKNOWN] Setup

IDE recommendations, minimum Rust version, Windows SDK requirements, and seed data are not declared.
