<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Code
-->

# Technical Debt

## [FACT] TODO/FIXME/HACK scan

No explicit `TODO`, `FIXME`, or `HACK` markers were found in the source scan.

## [FACT] Observed debt and risk

| Item | Evidence | Risk |
|---|---|---|
| Large monolithic UI/application modules | `src/app.rs`, `src/ui.rs`, `src/engine.rs` contain substantial state and behavior | Broad blast radius |
| Limited production observability | Worker observability disabled; no app telemetry/log framework found | Slow diagnosis |
| No measured latency baseline | No app benchmarks or runtime performance instrumentation found; the UI has a 5-second maintenance timer and 15/33 ms animation timers | Cannot attribute or prioritize latency from static inspection |
| Feature-specific thread spawning | Background work is split among module-owned threads, without a shared bounded executor; translation has its own concurrency limit | Bursts of finite jobs may contend for threads; measure before consolidating |
| E2E coverage not visible | Tests are embedded/unit; no browser automation directory found | UI/COM regressions |
| External SQLite via Windows `winsqlite3.dll` | `src/shell.rs` dynamically loads system library | Source-browser schema changes |
| Profile sync merge heuristics | `src/sync.rs` by URL/time and hash | Conflicts can overwrite/merge unexpectedly |
| Semantic update parser | `src/update.rs` only parses up to three numeric components | Edge-case tags may be unsupported |
| Native COM and Win32 unsafe code | `src/main.rs`, `src/engine.rs`, `src/app.rs` | Platform/API regressions |
| Worker compatibility date future-dated in repo context | `server/wrangler.jsonc` compatibility date `2026-12-01` | Runtime behavior should be version-tested |

## [UNKNOWN] Human-confirmed debt

Prioritized backlog, service owners, deprecation deadlines, and staffing capacity are not in repository evidence.

## [INFERRED] Recommended order

1. Capture repeatable Windows latency and idle-resource baselines before optimizations.
2. Use traces to choose bounded worker candidates; do not move Win32/WebView2/COM-affine work off its owning thread.
3. Split large modules in behavior-preserving slices with tests at each boundary.
4. Remove files only after reference, release-history, and cross-repository ownership checks; current tracked binaries and screenshots are not presumed redundant.
