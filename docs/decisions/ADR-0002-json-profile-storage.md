<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# ADR-0002: JSON Profile Storage and DPAPI

## Status

Implemented.

## Context

[FACT] Browser settings, bookmarks, history, session, and sync metadata are stored as JSON in profile folders. The Google refresh token is encrypted with Windows DPAPI.

## Decision

[FACT] Use profile-relative JSON files and DPAPI for the refresh token.

## Alternatives Considered

[UNKNOWN] SQL or embedded database alternatives are not documented.

## Consequences

- Files are portable and inspectable but require explicit compatibility and corruption handling.
- Refresh tokens are bound to the Windows account.
- Sync and backup behavior require merge rules.

## Do Not Change Unless

- Profile location, encryption, and sync compatibility are addressed together.
- A migration plan covers existing JSON and `.rusak` files.

## Code Evidence

- `src/store.rs`
- `src/sync.rs`
- `src/app.rs`
