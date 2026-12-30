<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8
Source of Truth: Config
-->

# Observability

## [FACT] Logging

- Browser application: no centralized logging subsystem found.
- Cloudflare Worker: `observability.enabled: false`.
- Build: GitHub Step Summary records commit and SHA-256 hashes.
- State: JSON files, `.rusak` parse backups, and UI/sync status.

## [FACT] Metrics

No application metrics or dashboards are declared.

## [FACT] Alert triage

| Alert / Error Signature | Meaning | First Place to Look |
|---|---|---|
| OAuth 503/worker unavailable | Missing secret/config or worker outage | Wrangler config, worker vars/secrets |
| Update mismatch | Release metadata/digest mismatch | `src/update.rs`, release assets |
| Build attestation failure | Provenance/permissions/identity | workflow and artifact list |
| Sync status error | OAuth/Drive/merge failure | `src/sync.rs`, local sync marker/token |

## [UNKNOWN]

Dashboards, alert thresholds, retention, telemetry, and on-call routing are not present.
