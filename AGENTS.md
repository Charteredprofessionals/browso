# Browso AI Agent Guide

Browso is a Rust/Win32 desktop browser and media player for Windows 10/11 using Microsoft WebView2. The canonical source, release metadata, and docs are in this repository. The clean Madify source baseline is preserved in the local `archive/madify-source-v1.2.3` branch of the former source checkout.

Critical docs: [change impact](docs/change-impact.md) — before changing code; [invariants](docs/invariants-and-gotchas.md) — before fragile changes; [troubleshooting](docs/troubleshooting.md) — outage diagnostics; [architecture](docs/architecture.md) — topology; [data model](docs/data-model.md) — persisted state; [security](docs/security.md) — OAuth/secrets; [testing](docs/testing.md) — verification; [deployment](docs/deployment.md) — release/build. Full index: [docs/README.md](docs/README.md).

## Hard Rules

- Never commit or copy `google.json`, OAuth secrets, refresh tokens, or private account data.
- Never place the Google client secret in Rust, build output, JSON, or logs.
- Preserve JSON compatibility and corruption behavior in `src/store.rs`.
- Preserve profile isolation and private-mode sync exclusions.
- Keep OAuth worker allowlists synchronized with `src/google.rs`.
- Verify update installers by SHA-256 before running/writing.
- Never remove profile data or user downloads without explicit approval.
- Update affected docs after code changes and add `[FACT]`, `[INFERRED]`, or `[UNKNOWN]` labels.

## Mandatory Workflow

Before changing code: read `docs/change-impact.md` and `docs/invariants-and-gotchas.md`.
After changing code: run the smallest relevant tests, then update affected docs.

## Commands

Run all commands from this repository root on 64-bit Windows with PowerShell:

```powershell
rustup default stable
.\build.ps1 -Test
cargo test -p madify
cargo test -p madify-setup
node server/test.mjs
cargo build --release -p madify
cargo build --release -p madify-setup
cargo fmt --check
```

Build from source: `.\build.ps1 -Test`.
Lint: no dedicated linter is configured; use `cargo fmt --check` plus tests.
Typecheck: Cargo test/build performs Rust type checking.
Run locally: `cargo run --release -p madify` or `dist\Madify.exe`.
Migrate: no migration framework; JSON compatibility is in `src/store.rs`.
