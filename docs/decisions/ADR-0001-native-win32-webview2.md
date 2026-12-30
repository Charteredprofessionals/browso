<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# ADR-0001: Native Win32 Shell with WebView2

## Status

Implemented.

## Context

[FACT] The application is a Rust Win32 browser whose own window, tabs, menus, and home page are drawn natively, while page rendering uses Microsoft WebView2.

## Decision

[FACT] Use `win32`, GDI+, and WebView2 rather than a cross-platform web UI framework.

## Alternatives Considered

[UNKNOWN] Alternative engines/frameworks are not documented in the repository.

## Consequences

- Native Windows integration and low app overhead.
- Platform support is Windows-only.
- Changes require Win32/WebView2 lifecycle and COM knowledge.

## Do Not Change Unless

- WebView2 runtime support and Windows 10/11 UI requirements are deliberately re-scoped.
- There is a replacement browser engine with equivalent download, extension, notification, and web rendering behavior.

## Code Evidence

- `src/main.rs`
- `src/app.rs`
- `src/engine.rs`
- `Cargo.toml`
