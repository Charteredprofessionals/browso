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
git clone --branch build/browso-v1.3.0-test --single-branch https://github.com/Charteredprofessionals/browso.git
cd browso
rustup default stable
.\build.ps1 -Test
```

The source is currently on the `build/browso-v1.3.0-test` branch; the repository's `main` branch does not yet contain the Rust codebase.

The script runs the browser tests, builds the browser and setup app in release mode, and creates the portable ZIP. Build output is in `dist\`:

- `Madify.exe` — the browser executable; Windows product metadata identifies it as Browso.
- `Browso-Setup.exe` — the Browso-branded per-user installer, embedding `Madify.exe`.
- `Madify-Setup.exe` — identical compatibility alias required by existing in-app updaters.
- `Madify-Portable.zip` — the browser, portable data folder, license, and tracked source files (excluding screenshots).

The installed browser filename and profile paths remain Madify-named for upgrade compatibility. To build only the browser, run `cargo build --release -p madify`; omit `-Test` from `build.ps1` to skip the browser unit tests.

## [FACT] Build details

`build.ps1` builds the `madify` and `madify-setup` Cargo packages. The setup package embeds the browser executable produced earlier in the script. `build.rs` embeds `assets/madify.ico` as the browser's Windows icon; `setup/build.rs` embeds that icon in the installer. `assets/make-icon.ps1` regenerates the PNG and ICO assets using Windows GDI+ and must be run on Windows before rebuilding after an icon change.

On GitHub Actions, `.github/workflows/build.yml` uses a Windows runner and runs the same `.\build.ps1 -Test` pipeline, then attests and uploads the files from `dist\`. The portable source archive is assembled from Git-tracked files, so source changes must be committed to be included in that archive.

## [FACT] Local services

- Browser: no local service required.
- Google sign-in: can use local `google.json` or the public Worker.
- Worker: Node test script only; Cloudflare Wrangler/secret setup is [UNKNOWN].

## [FACT] Test personas

No real test accounts are documented. Use a disposable Google account and dummy pages for sign-in/sync testing. Never commit `google.json` or refresh tokens.

## [UNKNOWN] Setup

IDE recommendations, minimum Rust version, Windows SDK requirements, and seed data are not declared.
