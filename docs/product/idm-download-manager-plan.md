<!--
Last Verified Date: 2026-12-30
Commit SHA: 6a484e8 (source); b59265e (release/docs)
Source of Truth: Code
-->

# IDM-Style Download Manager Plan

## [FACT] Evidence basis

- Browso already has a download page, real-time speed/ETA, pause/resume/cancellation, custom folders, persistent completed-download history, and WebView2 download integration.
- `src/dl.rs` owns download state and UI.
- `src/media.rs` owns direct-media and HLS downloads.
- `src/engine.rs` owns WebView2 download operations.
- `src/app.rs` coordinates downloads with tab lifetime and app shutdown.
- YouTube, DRM, encrypted HLS, and live streams are intentionally unsupported.

## [FACT] Browso v1 implementation slice

- The downloads page now offers **Pause all**, **Resume all**, and **Cancel all** in addition to per-download controls.
- Existing retry and byte-range reconnection behavior in the direct-media downloader is retained.
- Active-job persistence, restart recovery, multi-connection segmentation, bandwidth limits, and scheduling are not included in this first slice. This is a safe foundation, not a claim of full IDM parity.

## [INFERRED] Goal

Add IDM-style control and reliability without changing Browso's local-first, lightweight, and policy-restricted download behavior.

Primary goals:

- Faster downloads where servers support HTTP range requests.
- Reliable resume after dropped connections or app restart.
- Central control over bandwidth, retries, and queued downloads.
- Clear download progress, history, and destination management.

## [INFERRED] Proposed feature phases

### Phase 1: Reliability

1. Retry transient HTTP/network failures with bounded exponential backoff.
2. Detect HTTP range support and file size.
3. Persist active-job metadata and partial `.part` files.
4. Resume compatible downloads after app restart.
5. Preserve existing WebView2 download behavior as the fallback path.

Acceptance criteria:

- An interrupted range-capable download resumes without re-downloading unchanged bytes.
- An interrupted non-range download restarts cleanly.
- Partial files are never presented as completed downloads.
- Restarting Madify leaves only valid resumable jobs active.

### Phase 2: Segmentation

1. Split range-capable downloads into bounded segments.
2. Enforce a global maximum connection count.
3. Allocate connections per file through a configurable limit.
4. Aggregate segment progress into one download record.
5. Merge segments without overwriting an existing final file.

Acceptance criteria:

- Segments can be paused or canceled without corrupting the destination.
- Server `Accept-Ranges: bytes` and a valid content length are required.
- Unsupported servers fall back to one connection.
- The final filename and `.part` file lifecycle match current behavior.

### Phase 3: Queue and scheduling

1. Add queued, paused, downloading, completed, failed, and canceled states.
2. Add start-all, pause-all, and cancel-all operations.
3. Limit active downloads globally.
4. Add optional start/stop schedules.
5. Add category-based destination folders.

Acceptance criteria:

- Queue state persists across restart.
- Pausing the queue pauses every active job.
- Scheduled jobs do not start outside their allowed window.
- Category routing never replaces or overwrites existing files.

### Phase 4: Capture and organization

1. Add direct-link capture from the address and context menus.
2. Add batch URL import.
3. Add optional file categories and automatic destination selection.
4. Add checksum display where a server or manifest supplies it.
5. Add browser-download interception rules.

Acceptance criteria:

- Capture options are explicit and user-approved.
- Batch import validates schemes and rejects unsafe destination names.
- Automatic categorization never silently redirects without a visible setting.

### Phase 5: Bandwidth controls

1. Add global download bandwidth limit.
2. Add per-download bandwidth limit.
3. Coordinate limits across segment threads and direct media downloads.
4. Expose current and configured limits in the download UI.

Acceptance criteria:

- A global limit is not exceeded by the sum of active downloads.
- Turning the limit off restores normal transfer behavior.
- Pause/resume remains responsive at low limits.

## [FACT] Architecture changes

```mermaid
flowchart LR
  UI[Download UI] --> Queue[Download Queue]
  Menu[Address/Context Capture] --> Queue
  WebView[WebView2 Download] --> Adapter[Download Adapter]
  Queue --> Adapter
  Adapter --> Range[Range Segmenter]
  Adapter --> HLS[HLS Downloader]
  Adapter --> Web[WebView2 Operation]
  Range --> Net[HTTP Transfer]
  HLS --> Net
  Queue --> Store[JSON Job Metadata]
  Net --> Parts[Temporary .part Files]
  Parts --> Final[Final Files]
```

## [FACT] Module impact

| Module | Proposed responsibility |
|---|---|
| `src/dl.rs` | Expanded download records, queue state, aggregate progress, pause/resume/cancel controls |
| `src/media.rs` | Shared connection, retry, resume, and bandwidth primitives; retain HLS/DRM restrictions |
| `src/engine.rs` | WebView2 adapter and range capability detection |
| `src/app.rs` | Queue lifecycle, app shutdown, tab independence, UI events |
| `src/store.rs` | Versioned persisted queue/settings schema with compatibility rules |
| `src/ui.rs` | Queue controls, settings, category and bandwidth UI |

## [FACT] Persisted data proposal

Add a versioned active-job file in the profile, for example:

- `indirilenler.json` or a named equivalent
- Job ID
- Original URL
- Final and temporary paths
- Total size
- Bytes received
- Range capability
- Headers/cookies needed for restart
- Queue status
- Category
- Retry count
- Created/updated timestamps

Do not persist passwords, OAuth credentials, or refresh tokens in job metadata.

## [FACT] Data and invariant constraints

- Profile data remains isolated.
- Private and Ember downloads must not be written to persistent download history.
- A final file must never be overwritten.
- Temporary files must be cleaned on cancellation, failure, or app shutdown.
- Existing `.rusak` and temp-file/rename behavior remains unchanged.
- Downloaded files continue to receive the existing internet-zone marking.
- Range-capable and non-range downloads must use separate, tested paths.

## [FACT] Explicit non-goals

- YouTube downloading.
- DRM/CDM credential extraction.
- Circumventing DRM or encryption.
- Downloading live streams.
- Uploading, forwarding, or logging protected media.
- Replacing WebView2 downloads when a server or protocol is not supported.
- Exfiltrating cookies or credentials beyond the active download request.

## [FACT] Security constraints

- Validate URLs and schemes before starting network jobs.
- Reuse scoped cookies only for the originating origin.
- Restrict redirect targets according to an explicit allow/deny policy.
- Sanitize filenames with the existing Windows-safe filename rules.
- Enforce `.part` cleanup and disk-write limits.
- Do not log URLs containing credentials or signed parameters.

## [UNKNOWN] Product decisions

- Maximum global/per-file connection count.
- Default bandwidth limit.
- Queue scheduling behavior.
- Category folder defaults.
- Batch URL import limits.
- Whether segmentation is enabled by default.
- Supported remote/distributed download sources.
- Revenue or usage goals.

## [FACT] Verification plan

### Unit tests

- HTTP range detection.
- Segment assignment and merge.
- Resumed byte positions.
- Retry/backoff.
- Bandwidth throttling.
- Queue transitions.
- Filename collision handling.
- Job metadata compatibility.
- Cookie/header serialization.

### Integration tests

- Range server with pause/restart.
- Non-range server fallback.
- Dropped connection recovery.
- Browser restart with active jobs.
- Cancellation with multiple segments.
- Disk-full behavior.
- Private-window behavior.
- App shutdown while downloads are active.
- WebView2 and direct-HLS paths.

### Windows validation

- Network folder behavior.
- Antivirus settling.
- Zone.Identifier handling.
- Custom download folder.
- Windows 10/11 DPI and download UI.
- Multiple drives and existing filenames.

## [FACT] Recommended implementation order

1. Pause/resume/retry metadata foundation.
2. Range resume for direct HTTP downloads.
3. Segmented direct HTTP downloads.
4. Queue persistence and active limits.
5. Bandwidth controls.
6. URL capture and category organization.
7. Scheduling and batch import.
8. Optional browser-extension capture.

## [FACT] Rollout

- Ship behind a setting initially disabled or feature-gated.
- Preserve the existing download path while the new adapter is introduced.
- Add opt-in telemetry only if separately approved; current app has no usage-collection model.
- Provide rollback to the existing single-connection downloader.
