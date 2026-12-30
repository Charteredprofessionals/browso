<p align="center"><img src="images/icon.png" width="128" alt="Browso icon"></p>

<h1 align="center">Browso</h1>

<p align="center"><b>Browso v1 — browser and media player for Windows 10 and 11, written in Rust.</b></p>

<p align="center">
  <img src="https://img.shields.io/badge/Browso-v1.3.0-e02a55?label=version" alt="Browso version 1.3.0">
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-ff7a2f" alt="Windows 10 and 11">
  <img src="https://img.shields.io/badge/installer-4.2%20MB-ffa63a" alt="Installer size 4.2 MB">
</p>

<p align="center">
  <a href="https://github.com/Charteredprofessionals/browso/releases"><b>Releases</b></a>
  &nbsp;·&nbsp; <a href="https://getmadify.github.io/">Website</a>
  &nbsp;·&nbsp; <a href="https://getmadify.github.io/guide.html">Guide</a>
  &nbsp;·&nbsp; <a href="README.id.md">Bahasa Indonesia</a>
</p>

![Browso, a lightweight web browser for Windows, showing its volcano home page](images/home.png)

**Browso is a free, lightweight web browser and media player for Windows 10 and Windows 11.** Browso v1 is version 1.3.0. It has 12 color themes, encrypted DNS, ad and tracker blocking, download controls, local audio/video playback, and private tabs that close themselves.

Download the Browso-branded `Browso-Setup.exe`. The same installer is also published as `Madify-Setup.exe` for existing auto-updaters; the installed browser executable and profile paths keep their Madify names so upgrades preserve user data.

**Browso v1.3.0 is not released yet.** The Windows build, player/download smoke tests, and Madify upgrade checks must pass before publishing a Browso installer.

[Features](#signature-features) · [Install](#install) · [Shortcuts](#shortcuts) · [Privacy](#privacy) · [FAQ](#faq) · [Build from source](README.developer.md) · [Changelog](CHANGELOG.md)

## Why Browso

The whole app, from tabs to settings, is native Rust, about 3.6 MB. Nearly half of that is the ad blocker lists. Web pages are rendered by Microsoft's WebView2 (Chromium), which Windows 11 already includes, so sites work the way you expect. The web engine only starts when you open a website.

## Built with

- **Rust** — the entire browser: window, tabs, menus, settings, home page
- **Win32 API + GDI+** — the native window and its own-drawn interface
- **Microsoft WebView2 (Chromium)** — renders web pages; included with Windows 11
- **WinHTTP** — update checks and downloads
- **Chrome Web Store (CRX3)** — installing extensions

## Signature features

| | |
| --- | --- |
| **Living Crater** | A volcano on your home page. Its lava grows as memory use rises, and its sky follows the time of day. |
| **Ember tab** | A private tab that burns itself, its history, and its cookies after 5 to 60 minutes. Your normal tabs stay signed in. |
| **Fire meter** | Live memory use in the toolbar. One click puts every other tab to sleep without closing it. |
| **Memory limit** | Choose a ceiling. Past it, tabs you are not looking at go to sleep right away. |

## Everything else

- **12 themes** that recolor the whole window, with dark mode, AMOLED black, and a soft light mode
- **6 built-in wallpapers**, or your own image
- **Downloads** with real speed, time left, pause, resume, and a folder of your choice
- **Player** for local audio/video files (`Ctrl+O`) and direct media URLs, using WebView2's native controls and installed codecs
- **Bulk download controls** to pause, resume, or cancel active downloads together
- **Media downloads** for direct video and audio files and HLS streams (not YouTube or DRM-protected media)
- **Encrypted DNS**: Google, Cloudflare, Quad9, AdGuard, OpenDNS, CleanBrowsing, or your own server
- **Ad and tracker blocking** built from [EasyList and EasyPrivacy](https://easylist.to/), plus YouTube and Spotify ads. Pop-up tabs and known scam pages are stopped too
- **Page translation** right in place, in 22 languages
- **Extensions** from the Chrome Web Store, a `.crx` file, or a folder
- **Profiles**, tab groups, pinned tabs, and vertical tabs that open on hover
- **Customizable toolbar and start page**, a compact layout, and an interface size from 90% to 150%
- **Sites that never sleep**, for music, chat, and long-running pages
- **Password import** from a CSV file
- **Optional sync** of bookmarks, history, and settings through your own Google Drive
- **Website notifications** in Windows, for sites you allow
- **Shortcuts you can change**, and your own search engines
- **Bookmark folders** you can drag into order, with import from other browsers and export
- **Seven languages:** English, Indonesia, Español, 中文, العربية (with a right-to-left layout), Tiếng Việt, Русский
- **Zoom for each site**, and an option to darken sites without a dark mode
- Bookmarks, history, private windows, print, find in page, and session restore
- Update notices inside the browser, checked against the release's SHA-256 before installing

<table>
  <tr>
    <td><img src="images/themes.png" alt="Browso settings with 12 browser themes"></td>
    <td><img src="images/downloads.png" alt="Browso download manager with real speed and time left"></td>
  </tr>
  <tr>
    <td><img src="images/dns.png" alt="Encrypted DNS settings in the Neon theme"></td>
    <td><img src="images/light.png" alt="Browso light mode in the Ocean theme"></td>
  </tr>
</table>

## Install

1. After Browso v1.3.0 is released, download **Browso-Setup.exe** from the [releases page](https://github.com/Charteredprofessionals/browso/releases).
2. Open it and choose **Install now**. No administrator rights are needed.
3. If the previous Madify version is installed, the installer finds it and offers to update it.

Browso is not code-signed yet, so Windows SmartScreen may show a warning. Compare the file's SHA-256 with the one on the release page before choosing **More info → Run anyway**.

Microsoft reviewed the 1.2.1 installer and decided it is not malware. Since 1.2.1 the release files are built in public by GitHub Actions, so you can check that your download comes from the source code with the [GitHub CLI](https://cli.github.com/):

```powershell
gh attestation verify Browso-Setup.exe --repo Charteredprofessionals/browso
```

### Portable version

After a Browso release is published, download **Madify-Portable.zip** (the legacy archive name) from the [releases page](https://github.com/Charteredprofessionals/browso/releases), unzip it, and run `Madify.exe`. Your data stays in the `data` folder next to it.

### Install from PowerShell

Version 1.0.1 and later can install without a window:

```powershell
$f = "$env:TEMP\Browso-Setup.exe"
Invoke-WebRequest https://github.com/Charteredprofessionals/browso/releases/latest/download/Browso-Setup.exe -OutFile $f
Get-FileHash $f
Start-Process $f --silent -Wait
```

`Get-FileHash` prints the SHA-256, so you can compare it with the release page. Run the same commands to update. Close Browso first.

### Remove

To remove Browso, open **Settings → Apps → Installed apps** in Windows. Your bookmarks and history stay unless you choose to delete them.

**Requirements:** Windows 10 or 11 (64-bit) and the [WebView2 Runtime](https://developer.microsoft.com/microsoft-edge/webview2/), included in Windows 11.

![Browso installer](images/installer.png)

## Shortcuts

| Keys | Action |
| --- | --- |
| `Ctrl+T` / `Ctrl+W` / `Ctrl+Shift+T` | New tab / close / reopen |
| `Ctrl+O` | Open local audio/video file |
| `Ctrl+Shift+E` | Ember tab |
| `Ctrl+Shift+N` | Private window |
| `Ctrl+Tab` | Switch tab |
| `Ctrl+L` | Address bar |
| `Ctrl+Shift+V` | Paste and go, in the address bar |
| `Ctrl+Enter` | Complete a name with `www.` and `.com`, in the address bar |
| `Ctrl+D` / `Ctrl+Shift+O` | Bookmark this page / all bookmarks |
| `Ctrl+H` / `Ctrl+J` | History / downloads |
| `Ctrl+F` | Find in page |
| `Ctrl+S` | Save page |
| `Alt+T` | Translate this page, or show the original |
| `F11`, then `F11` or `Esc` | Enter and leave full screen |

You can change most of these in **Settings → Shortcuts**.

## Privacy

Bookmarks, history, and settings stay on your computer unless you turn on sync, which keeps a copy in your own Google Drive. Browso collects no usage data. Its only server handles Google sign-in and sync, and never receives your password, bookmarks, or history. It contacts GitHub to look for new versions, and you can turn that off in **Settings → About**. When you translate a page or selected text, that text is sent to Google Translate. The WebView2 engine is made by Microsoft and follows Microsoft's own privacy terms. Read the full [privacy policy](https://getmadify.github.io/privacy.html).

## FAQ

**Is Browso free?**
Yes. It has no ads of its own or paid features, and you do not need an account.

**Is Browso a Chromium browser?**
Web pages and local media are rendered by Microsoft WebView2, which is based on Chromium. The window, tabs, menus, settings, and home page are Browso's own Rust code.

**Is Browso open source?**
Yes. Browso is open source under the [MIT license](LICENSE). The full source code is in this repository; see the [developer build guide](README.developer.md). Issues are tracked in [madriztra/Madify](https://github.com/madriztra/Madify/issues).

**How much memory does it use?**
Before you open a website, only the small Browso app is running. After that, memory depends on the sites you open. The fire meter shows the current total, and the memory limit puts idle tabs to sleep.

**Does it block ads?**
It blocks ads and trackers with EasyList and EasyPrivacy, and hides YouTube and Spotify ads. Spotify audio ads mixed into the music stream cannot be removed.

**Can I change the DNS server?**
Yes, in **Settings → DNS**. Only Browso uses it, so your Windows settings stay the same.

**Does it run on macOS or Linux?**
Not yet. [Linux](https://github.com/madriztra/Madify/issues/1) is planned and [macOS](https://github.com/madriztra/Madify/issues/2) is under consideration, with no release date for either. Add a 👍 to the one you want.

## Coming soon: Browso Engine

We are exploring a move from Microsoft WebView2 to our own web engine, **Browso Engine**, in a future update. It is still early and there is no release date yet.

## Not included yet

More than one normal window.

## Feedback

If Browso is useful to you, a star helps other people find it.

Found a problem or have an idea? [Open an issue](https://github.com/madriztra/Madify/issues/new/choose). Want to help with the code? The source is in this repository — see [how to contribute](CONTRIBUTING.md), [how to build it](README.developer.md), and [how to report a security problem](SECURITY.md).

---

© 2026 madriztra. Browso is open source under the [MIT license](LICENSE); its source, releases, and documentation are in this repository. Report issues in [madriztra/Madify](https://github.com/madriztra/Madify/issues).
