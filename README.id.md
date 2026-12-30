<p align="center"><img src="images/icon.png" width="128" alt="Ikon Browso"></p>

<h1 align="center">Browso</h1>

<p align="center"><b>Browso v1 — browser sekaligus pemutar media untuk Windows 10 dan 11, ditulis dengan Rust.</b></p>

<p align="center">
  <a href="https://github.com/Charteredprofessionals/browso/releases"><b>Rilis</b></a>
  &nbsp;·&nbsp; <a href="https://getmadify.github.io/">Website</a>
  &nbsp;·&nbsp; <a href="https://getmadify.github.io/guide.html">Panduan</a>
  &nbsp;·&nbsp; <a href="README.md">English</a>
</p>

![Browso, browser ringan untuk Windows, dengan gunung api di beranda](images/home.png)

**Browso adalah browser sekaligus pemutar media gratis dan ringan untuk Windows 10 dan Windows 11.** Browso v1 menggunakan versi 1.3.0. Ada 12 tema warna, DNS terenkripsi, pemblokir iklan dan pelacak, kontrol unduhan, pemutaran audio/video lokal, dan tab privat yang menutup sendiri.

Nama berkas installer, executable, dan folder data tetap memakai nama Madify agar instalasi dan data lama tetap kompatibel.

**Browso v1.3.0 belum dirilis.** Build Windows, pengujian pemutar dan unduhan, serta pemeriksaan pembaruan dari Madify harus lulus sebelum installer Browso diterbitkan.

## Dibangun dengan

- **Rust** — seluruh browser: jendela, tab, menu, pengaturan, beranda
- **Win32 API + GDI+** — jendela native dan antarmuka yang digambar sendiri
- **Microsoft WebView2 (Chromium)** — merender halaman web; sudah ada di Windows 11
- **WinHTTP** — cek pembaruan dan unduhan
- **Chrome Web Store (CRX3)** — memasang ekstensi

## Fitur khas

| | |
| --- | --- |
| **Kawah Hidup** | Gunung api di beranda. Lavanya membesar saat memori naik, dan langitnya mengikuti jam. |
| **Tab Bara** | Tab privat yang menutup sendiri beserta riwayat dan cookie-nya setelah 5 sampai 60 menit. Login di tab biasa tetap aman. |
| **Meter Api** | Pemakaian memori langsung di toolbar. Satu klik menidurkan semua tab lain tanpa menutupnya. |
| **Batas memori** | Tentukan batasnya. Kalau terlewati, tab yang tidak sedang dilihat langsung ditidurkan. |

## Fitur lainnya

- 12 tema, 6 wallpaper bawaan atau gambar sendiri, mode gelap, dan mode terang yang lembut
- Unduhan dengan kecepatan asli, sisa waktu, jeda, lanjutkan, dan folder pilihan sendiri
- Jeda, lanjutkan, atau batalkan semua unduhan aktif sekaligus
- Pemutar audio/video lokal (`Ctrl+O`) dan URL media langsung, memakai kontrol bawaan WebView2 dan codec Windows
- Unduh media untuk berkas video dan audio langsung serta HLS (bukan YouTube atau media ber-DRM)
- DNS terenkripsi: Google, Cloudflare, Quad9, AdGuard, OpenDNS, CleanBrowsing, atau server sendiri
- Pemblokir iklan dan pelacak dari [EasyList dan EasyPrivacy](https://easylist.to/), plus iklan YouTube dan Spotify. Tab pop-up dan halaman penipuan yang dikenal juga dicegah
- Terjemahan halaman langsung di tempat, ke 22 bahasa (`Alt+T`)
- Ekstensi dari Chrome Web Store, berkas `.crx`, atau folder
- Zoom per situs, dan pilihan menggelapkan situs yang tidak punya mode gelap
- Mode warna AMOLED, tampilan ringkas, ukuran tampilan 90% sampai 150%, serta toolbar dan halaman awal yang bisa diatur
- Daftar situs yang tidak pernah ditidurkan
- Profil, grup tab, tab tersemat, dan tab vertikal yang terbuka saat disentuh kursor
- Impor kata sandi dari berkas CSV
- Sinkron bookmark, riwayat, dan pengaturan lewat Google Drive milikmu (opsional)
- Notifikasi situs di Windows, untuk situs yang kamu izinkan
- Pintasan yang bisa diubah dan mesin pencari sendiri
- Folder bookmark, serta impor dan ekspor bookmark
- Bahasa Indonesia, English, Español, 中文, العربية (tampilan kanan ke kiri), Tiếng Việt, dan Русский
- Bookmark, riwayat, jendela privat, zoom, cetak, cari di halaman, dan pemulihan sesi

![Pengaturan tema Browso](images/themes.png)

## Pasang

1. Setelah Browso v1.3.0 dirilis, unduh **Browso-Setup.exe** dari [halaman rilis](https://github.com/Charteredprofessionals/browso/releases). Alias identik `Madify-Setup.exe` tetap tersedia untuk pembaruan otomatis versi lama.
2. Buka, pilih **Indonesia**, lalu **Pasang sekarang**. Tidak perlu hak administrator.
3. Kalau Madify sudah terpasang, installer akan mendeteksinya dan menawarkan pembaruan.

Browso belum punya tanda tangan digital, jadi Windows SmartScreen bisa memunculkan peringatan. Cocokkan SHA-256 berkasnya dengan halaman rilis sebelum memilih **More info → Run anyway**.

Microsoft sudah memeriksa installer 1.2.1 dan memutuskan berkas itu bukan malware. Sejak 1.2.1 berkas rilis dibangun secara terbuka oleh GitHub Actions, jadi asalnya bisa dicek dengan [GitHub CLI](https://cli.github.com/):

```powershell
gh attestation verify Browso-Setup.exe --repo Charteredprofessionals/browso
```

### Versi portable

Setelah rilis Browso diterbitkan, unduh **Madify-Portable.zip** (nama arsip lama) dari [halaman rilis](https://github.com/Charteredprofessionals/browso/releases), ekstrak, lalu jalankan `Madify.exe`. Datamu tersimpan di folder `data` di sebelahnya.

### Pasang lewat PowerShell

Versi 1.0.1 ke atas bisa dipasang tanpa jendela:

```powershell
$f = "$env:TEMP\Browso-Setup.exe"
Invoke-WebRequest https://github.com/Charteredprofessionals/browso/releases/latest/download/Browso-Setup.exe -OutFile $f
Get-FileHash $f
Start-Process $f --silent -Wait
```

`Get-FileHash` menampilkan SHA-256, supaya bisa kamu cocokkan dengan halaman rilis. Perintah yang sama juga dipakai untuk memperbarui. Tutup Browso dulu.

**Kebutuhan:** Windows 10 atau 11 (64-bit) dan [WebView2 Runtime](https://developer.microsoft.com/microsoft-edge/webview2/), yang sudah ada di Windows 11.

## Segera hadir: Browso Engine

Kami sedang menjajaki perpindahan dari Microsoft WebView2 ke mesin web buatan sendiri, **Browso Engine**, di pembaruan mendatang. Masih tahap awal dan belum ada tanggal rilisnya.

## Linux dan macOS

Belum tersedia. Versi [Linux](https://github.com/madriztra/Madify/issues/1) direncanakan dan versi [macOS](https://github.com/madriztra/Madify/issues/2) masih dipertimbangkan, keduanya belum punya tanggal rilis. Beri 👍 di issue yang kamu inginkan.

## Privasi

Bookmark, riwayat, dan pengaturan tetap di komputermu, kecuali kamu menyalakan sinkron, yang menyimpan salinannya di Google Drive milikmu. Browso tidak mengumpulkan data pemakaian. Server login Google dan sinkron tidak menerima kata sandi, bookmark, atau riwayatmu. Saat kamu menerjemahkan halaman atau teks pilihan, teksnya dikirim ke Google Translate. Baca [kebijakan privasi](https://getmadify.github.io/privacy.html).

## Masukan

Ada masalah atau ide? [Buat issue](https://github.com/madriztra/Madify/issues/new/choose), boleh dalam bahasa Indonesia. Mau bantu kodenya? Kode sumber Browso ada di repositori ini — lihat [panduan build](README.developer.md) dan [cara berkontribusi](CONTRIBUTING.md).

---

© 2026 madriztra. Browso open source di bawah [lisensi MIT](LICENSE); kode sumber, rilis, dan dokumentasinya ada di repositori ini. Laporkan issue di [madriztra/Madify](https://github.com/madriztra/Madify/issues).
