<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Release Process

## [FACT] Versioning

Semantic-looking three-part versions are stored in `Cargo.toml` and compared in `src/update.rs`; tags and changelog entries use `1.2.3`/`v*`.

## [FACT] Changelog

Release repository `CHANGELOG.md` contains versioned feature/fix entries.

## [FACT] Branching and review

Contributions are documented as issue first, fork/branch, focused change, test, PR. The root repository contains the PR template and source.

## [FACT] Emergency hotfix

No explicit hotfix procedure is documented. Use the normal PR/test/tag flow until a human-approved exception is recorded.

## [UNKNOWN] Release approvals

Required reviewers, release manager, signing authority, and emergency contacts are not present.
