<p align="right"><a href="README.md">English</a> · <a href="README.ru.md">Русский</a></p>

<p align="center"><img src="assets/icon.png" width="112" alt="Browso icon"></p>

<h1 align="center">Browso</h1>

<p align="center"><b>Browso v1 — a lightweight web browser and media player for Windows 10 and 11, written in Rust.</b></p>

<p align="center">
  <a href="https://github.com/Charteredprofessionals/browso/releases"><b>Releases</b></a>
  &nbsp;·&nbsp; <a href="https://getmadify.github.io/">Website</a>
  &nbsp;·&nbsp; <a href="https://github.com/Charteredprofessionals/browso/releases">Releases</a>
  &nbsp;·&nbsp; <a href="#contributing">Contributing</a>
</p>

Browso is a free, lightweight web browser for Windows. The whole app — window, tabs, menus, settings, home page — is native Rust. Web pages and selected local media are rendered by Microsoft's WebView2 (Chromium), which Windows 11 already includes. The first Browso build is version 1.3.0. Users download `Browso-Setup.exe`; the identical `Madify-Setup.exe` alias remains for existing auto-updaters, and the installed browser executable and data paths keep their Madify names for upgrade compatibility.

This repository holds the source, releases, and documentation. Report issues in [madriztra/Madify](https://github.com/madriztra/Madify/issues).

Use `Ctrl+O` to open a local audio or video file. Direct media URLs can also be opened from the address bar. Supported playback depends on WebView2 and Windows codecs.

**Browso v1.3.0 is not released yet.** The Windows build and player, download, and upgrade checks must pass before publishing an installer.

The downloads page also has Pause all, Resume all, and Cancel all actions in addition to the controls on each download.

## Build

You need [Rust](https://rustup.rs/) with the MSVC toolchain on 64-bit Windows.

```powershell
.\build.ps1 -Test
```

This runs the tests and writes `Madify.exe`, `Browso-Setup.exe`, `Madify-Setup.exe`, and `Madify-Portable.zip` to `dist\`. The two installer files are identical; the legacy name preserves existing update paths. Drop `-Test` to skip the tests. The portable zip also contains this source code, in `Madify\source`, without the screenshots; `build.ps1` works from there too. To build just the browser binary:

```powershell
cargo build --release -p madify
```

## Project layout

| Path | What it is |
| --- | --- |
| `src/` | The browser: window, tabs, UI drawing, settings, home page, extensions |
| `src/engine.rs` | WebView2 integration (the Chromium web engine) |
| `src/crx.rs`, `src/ext.rs` | Chrome Web Store extensions (CRX3 download and management) |
| `src/passwords.rs` | Import of passwords from a CSV file into the profile's own encrypted store |
| `src/translate.rs` | Page translator and quick translate, contributed by [PhamTriHien](https://github.com/PhamTriHien) |
| `src/google.rs`, `src/sync.rs` | Optional Google sign-in (OAuth) and sync |
| `setup/` | The installer and uninstaller (one self-drawn exe) |
| `assets/` | Icon, logo, and `lang.txt` (the seven-language string table; Russian contributed by [Voinorovskii](https://github.com/Voinorovskii)) |
| `store/` | Microsoft Store packaging |
| `build.ps1` | Builds the browser, the installer, and the portable zip into `dist\` |

Interface strings are keyed in Indonesian in the code and translated in `assets/lang.txt` as `id|en|es|zh|ar|vi|ru`. The Russian interface is selected automatically on Russian Windows during the first launch; otherwise English is used until the user chooses another language. The tests check that every key is present in all seven languages.

## Contributing

Contributions are welcome — bug fixes, features, translations, and documentation.

1. Open an [issue](https://github.com/madriztra/Madify/issues) first for anything larger than a small fix, so we can agree on the approach.
2. Fork, create a branch, and make your change. Keep it focused.
3. Run `.\build.ps1 -Test` and make sure the tests pass.
4. Open a pull request describing what changed and why.

Please keep the code style consistent with what is already there. Contributors agree to the [Contributor License Agreement](CLA.md) with a comment in their first pull request.

## Google sign-in (optional)

Google asks for a client secret when Browso signs in. The secret is not in the app or in this repository: a small helper in [`server`](server) adds it to the token request and stores nothing. To use your own Google Cloud client instead, put its `google.json` beside `Madify.exe` or in the data folder. That file is git-ignored and is never built into the app.

## License

[MIT](LICENSE) © 2026 madriztra. The [CLA](CLA.md) applies to contributors only.

Browso renders pages with Microsoft WebView2, which is made by Microsoft and governed by Microsoft's own terms.
