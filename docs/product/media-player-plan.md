<!--
Last Verified Date: 2026-12-30
Source of Truth: Code (working tree based on source 6a484e8)
-->

# Browso Media Player Plan

## [FACT] Current implementation slice

- `Ctrl+O` and the application menu open a native Windows file picker filtered for common audio and video formats.
- The selected file opens in a normal Browso tab as a `file:///` URL and uses WebView2's built-in media playback controls.
- Direct media URLs can be opened from the address bar; supported codecs and containers depend on WebView2 and Windows.
- Browser tabs remain the playback surface. Normal-profile local media URLs can be stored in the saved-tab session file; private mode and Ember tabs are not persisted. Playback position and playlists are not saved.

## [INFERRED] Next steps

1. Validate local files, seek, volume, playback speed, and fullscreen on Windows 10 and 11.
2. Add a dedicated player view and session-only playlist if users need transport controls independent of the page's native controls.
3. Consider subtitle selection and resume position only after deciding how to store media metadata without leaking private paths.
4. Evaluate HLS and DASH playback as separate protocol work; do not assume WebView2 supports them natively.

## [FACT] Security constraints

- The player feature uses WebView2 and the native file picker; it does not bundle `CockpitPlayer.zip`, load remote scripts, contact a companion gateway, or accept query-string auto-actions.
- Local files are opened only after an explicit user selection.
- No permissions, cookie extraction, download capture, microphone use, or recording APIs are added for playback.
- DRM circumvention and protected-media extraction are out of scope.

## [UNKNOWN] Product decisions

- Whether playback should have a dedicated window or remain in browser tabs.
- Whether a persistent playlist or resume position is desirable.
- The exact codecs and containers Browso will guarantee across supported Windows installations.
- Whether network-stream playback should be limited to direct media URLs or later add HLS/DASH support.
