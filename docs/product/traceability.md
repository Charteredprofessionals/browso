<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Traceability

| Requirement ID | Implementing Code | Verification Test | Doc Reference | Status |
|---|---|---|---|---|
| FR-001 | `src/main.rs` | No explicit test found | architecture/system map | Untested |
| FR-002 | `src/store.rs`, `src/app.rs` | `src/store.rs` tests | data model | Partial |
| FR-003 | `src/store.rs` | `src/store.rs` tests | data model | Covered |
| FR-004 | `src/engine.rs` | No explicit E2E found | architecture | Untested |
| FR-005 | `src/blocker.rs` | `src/blocker.rs` tests | testing | Partial |
| FR-006 | `src/shell.rs`, `src/passwords.rs` | Module tests | testing | Partial |
| FR-007 | `src/google.rs`, `src/sync.rs` | OAuth/worker tests; no sync E2E | testing | Partial |
| FR-008 | `src/update.rs` | `src/update_test.rs` | troubleshooting | Covered |
| FR-009 | `src/crx.rs`, `src/ext.rs` | `src/crx.rs` tests | testing | Partial |
| FR-010 | `setup/src/*` | No setup test suite found | deployment/runbook | Untested |
| NFR-003 | `src/store.rs` | No DPAPI test found | security | Untested |
| NFR-007 | `src/update.rs` | `src/update_test.rs` | security | Covered |

## [FACT] Orphaned modules

No formal requirement mapping exists for `src/note.rs`, `src/scene.rs`, `src/inspeksi.rs`, `src/keys.rs`, `src/lang.rs`, `src/icon.rs`, `src/gfx.rs`, `src/media.rs` before this matrix. A [FACT] documentation-only orphan flag was used; a formal requirement owner is [UNKNOWN].
