<p align="center"><img src="crates/app/assets/brand/mizxplore-96.png" width="96" alt="Logo mizXplore"></p>

<h1 align="center">mizXplore</h1>

<p align="center"><b>File explorer Windows yang tidak pernah nge-freeze.</b><br>
Di-render GPU, ditulis dengan Rust, satu exe kecil. Oleh Mizui Studio.</p>

<p align="center">
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-8b5cf6" alt="Windows 10 dan 11">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-AGPL--3.0-8b5cf6" alt="AGPL-3.0"></a>
  <img src="https://img.shields.io/badge/versi-0.12.3-8b5cf6" alt="Versi 0.12.3">
</p>

> **mizXplore adalah fork dari [Arke](https://github.com/Koimsurai/Arke) oleh Koimsurai.**
> Arke © 2026 Koimsurai, lisensi AGPL-3.0. mizXplore mengganti nama, logo, tema,
> dan identitas aplikasi menjadi milik Mizui Studio, tanpa mengubah cara kerja
> file explorer-nya. Semua atribusi dan lisensi asli dipertahankan — lihat
> [NOTICE](NOTICE), [LICENSE](LICENSE), dan bagian [Atribusi](#atribusi) di bawah.
> README Inggris asli Arke tersimpan sebagai [README-ARKE-UPSTREAM.md](README-ARKE-UPSTREAM.md).

## Kenapa mizXplore

- **Tetap responsif.** Listing, sorting, thumbnail, pencarian, dan operasi file
  semuanya jalan di luar UI thread. Folder berisi 100.000 file atau network
  share yang offline tidak membuatmu berhenti scroll, mengetik, atau pindah tab.
- **Menemukan apa pun, seketika.** mizXplore menyimpan indeks nama file dari
  drive lokalmu, dan indeks itu selalu up to date begitu kamu membukanya.
- **Dibuat untuk banyak folder sekaligus.** Tab di sidebar vertikal,
  workspace, dan dua panel yang bisa browsing sinkron atau membandingkan isi.
- **Aman untuk sistemmu.** Tidak ada yang berubah di Windows kecuali kamu yang
  memintanya ([apa saja yang bisa berubah, dan cara mengembalikannya](docs/system-changes.md)).
  Shell extension dari program lain berjalan di proses terpisah, jadi extension
  yang bermasalah tidak bisa menjatuhkan mizXplore.

## Fitur

- **Layout editor** — seret tombol toolbar dan bagian sidebar langsung di jendela, sembunyikan yang tidak dipakai.
- **Photos view** — foto dengan bentuk aslinya, tanpa crop, bulan dan tahun di sampingnya.
- **Split view** — dua panel dalam satu tab, browsing sinkron atau bandingkan isinya.
- **Quick Look** — tekan Space untuk preview gambar, camera raw, PDF, Office, Markdown, kode, arsip, video, dan audio.
- **Context menu cepat** — menu milik mizXplore sendiri, menu Windows lengkap tinggal satu klik.
- **Warna kamu** — tema gelap Mizui sebagai default (ungu `#8B5CF6`, indigo `#4F46E5`, cyan `#67E8F9`), tema terang dan abu-abu gelap tetap tersedia, plus pilihan warna aksen.
- **Search** — sambil mengetik, di satu folder atau seluruh komputer, dengan filter jenis, ukuran, dan tanggal, plus pencarian isi file ([sintaks pencarian](docs/search.md)).
- **File** — antrean yang bisa di-pause, undo/redo, batch rename, dan shelf untuk mengumpulkan file.
- **Places** — network share yang cepat gagal saat offline, status OneDrive, HP, SFTP dan WebDAV (eksperimental), arsip zip, 7z, tar, dan RAR.
- **Windows** — opsional membuka folder sebagai pengganti File Explorer, dan script/launcher bisa berbicara dengannya ([integrasi](docs/integration.md)).
- **Keyboard dan screen reader** — semua bisa dijangkau dari keyboard, semua shortcut bisa diubah ([panduan keyboard](docs/keyboard.md)), dan bekerja dengan screen reader (dicek dengan NVDA).

[Semua fitur](docs/features.md) · [Changelog upstream](CHANGELOG.md)

## Install

Rilis pertama (0.12.3) disediakan sebagai:

- **Installer** (`mizxplore-setup.exe`): masuk ke Start menu dan Settings › Apps, untuk akunmu tanpa persetujuan administrator, atau untuk semua pengguna.
- **Portable** (`mizxplore.exe`): satu exe yang jalan dari folder mana saja. Settings › About and updates › **Remove mizXplore from this PC** akan menghapusnya.

> Belum ada rilis resmi mizXplore di GitHub — build pertama dibuat lewat
> GitHub Actions (lihat [Build](#build)). Sampai ada rilis, jangan unduh
> "mizxplore" dari situs lain: situs unduhan selain repo Mizui Studio bukan
> milik kami.

### Yang berubah dari Arke

| | Arke | mizXplore 0.12.3 |
| --- | --- | --- |
| Nama / exe | Arke / `arke.exe` | mizXplore / `mizxplore.exe` |
| Pembuat | Koimsurai | Mizui Studio |
| Logo | Oranye Arke | Ribbon Geometris Mizui Studio |
| Tema default | Mengikuti Windows, aksen oranye | Gelap Mizui (ungu `#8B5CF6`) |
| Folder pengaturan | `%APPDATA%\Arke` | `%APPDATA%\mizXplore` |
| Log / indeks | `%LOCALAPPDATA%\Arke` | `%LOCALAPPDATA%\mizXplore` |
| Layanan pencarian | `ArkeIndex` | `MizXploreIndex` |
| AppUserModelID | `Koimsurai.Arke` | `MizuiStudio.mizXplore` |
| Update otomatis | Cek GitHub Arke tiap jam | **Mati** — tidak ada cek update di rilis ini |
| Scoop / winget | `scoop update arke` | Belum tersedia |

Pengaturan Arke lama **tidak** dipindah otomatis. Kalau kamu pernah memakai Arke
dan ingin membawa pengaturannya, salin isi `%APPDATA%\Arke` ke
`%APPDATA%\mizXplore` sebelum pertama kali menjalankan mizXplore (saat
mizXplore tidak jalan). File ekspor pengaturan Arke lama (`arke_settings_export`)
tetap bisa diimpor; ekspor baru memakai penanda `mizxplore_settings_export`.
Password SFTP/WebDAV yang tersimpan di Windows Credential Manager tidak ikut
pindah (penandanya beda: `mizXplore:`), jadi kamu perlu menyimpannya ulang sekali.

## Update

**Di rilis ini update otomatis dimatikan.** mizXplore tidak menghubungi GitHub
untuk mengecek versi baru, dan tidak mengunduh apa pun. Pengaturan
"Update automatically" default-nya mati. Kalau nanti ada kanal rilis mizXplore
(repo GitHub + kunci penandatanganan baru milik Mizui Studio), update akan
dinyalakan lagi dan diumumkan di README ini. Sampai saat itu, unduh versi baru
hanya dari repo Mizui Studio dan cek SHA-256-nya.

## Build

Kamu butuh Windows 10 atau 11, MSVC build tools, dan rustup.

```bash
cargo mizxplore              # jalankan (alias cargo, lihat .cargo/config.toml)
cargo nextest run --workspace  # tes
cargo xtask build stable     # build rilis: dist/mizxplore-0.12.3.exe (+ installer kalau Inno Setup terpasang)
```

### Build lewat GitHub Actions (tanpa PC Windows)

Repo ini punya workflow `.github/workflows/mizxplore-windows.yml`. Cara pakai:

1. Push fork ini ke repo GitHub `septianwikrama2-lab/mizxplore`.
2. Buka tab **Actions** › **mizXplore Windows Build** › **Run workflow**.
3. Tunggu sampai selesai (sekitar 20 menit, seperti build Arke upstream).
4. Unduh artifact `mizxplore-windows-x64` — isinya `mizxplore-0.12.3.exe`
   dan, kalau Inno Setup berhasil, `mizxplore-0.12.3-setup.exe`.

Exe hasil Actions **tidak ditandatangani kode (unsigned)**, jadi SmartScreen
mungkin meminta konfirmasi saat pertama kali dijalankan. Setiap build
menyertakan SHA-256 — cocokkan sebelum menjalankan.

> Workflow `release.yml` upstream (publish otomatis saat push tag `v*`) masih
> ada, tapi sengaja belum aktif untuk mizXplore: `release.toml` tidak berisi
> repo (updater mati) dan tidak ada `MINISIGN_SECRET_KEY` untuk penandatanganan.
> Jangan push tag `v*` sebelum repo rilis + kunci baru disiapkan.

## FAQ

<details>
<summary><b>Apakah AGPL berpengaruh kalau saya hanya memakai mizXplore, di rumah atau di kantor?</b></summary>

Tidak. Lisensi hanya menambah kewajiban saat kamu mendistribusikan mizXplore
yang sudah dimodifikasi (atau menawarkannya lewat jaringan); memakainya,
termasuk di dalam perusahaan, tidak membawa kewajiban apa pun.

</details>

<details>
<summary><b>Apa yang diubah mizXplore di sistem saya, dan bagaimana cara menghapusnya?</b></summary>

Tidak ada kecuali kamu yang meminta. Installer, layanan pencarian opsional, dan
pengaturan "Open folders in mizXplore" menulis ke registry, dan masing-masing
bisa dibatalkan saat kamu menghapusnya atau mematikannya.
[Yang diubah mizXplore di sistemmu](docs/system-changes.md) berisi semua key dan
file-nya. Settings › About and updates › **Remove mizXplore from this PC**
menghapus semuanya.

Dari terminal atau script: `mizxplore --uninstall`, dengan `--keep-settings`,
`--quiet`, atau `--dry-run` (hanya menampilkan yang akan dihapus).

</details>

<details>
<summary><b>Kenapa SmartScreen atau antivirus memperingatkan?</b></summary>

Exe-nya belum ditandatangani kode, dan exe unsigned yang baru belum punya
reputasi di SmartScreen. Setiap rilis disertai checksum SHA-256, dan kamu bisa
build dari source sendiri.

Sebagian antivirus memblokir setiap versi baru sampai kamu mengizinkannya. Kalau
antivirus menghentikan versi baru setelah update, mizXplore mengembalikan versi
sebelumnya dan memberitahumu; izinkan `mizxplore.exe` lalu update lagi.

</details>

<details>
<summary><b>Apakah ada versi Linux atau macOS?</b></summary>

Belum. `crates/core` sebagian besar tidak tergantung platform, tapi bagian
yang membuat mizXplore cepat di Windows (indeks MFT, integrasi shell) khusus
Windows. Sama seperti Arke upstream.

</details>

## Yang tidak dilakukan mizXplore

Sama seperti Arke upstream, dan sudah diputuskan ([alasan dan alternatifnya](docs/what-mizxplore-wont-do.md)):

- **Plugin yang berjalan di dalam mizXplore.** Program lain bekerja dengannya lewat [API integrasi](docs/integration.md).
- **Menyisipkan kode ke program lain**, misalnya mengganti dialog Open/Save mereka.
- **Berjalan sebagai administrator sendiri.** Hanya operasi yang butuh yang akan meminta.
- **Dukungan khusus untuk satu program.**
- **Akses jaringan yang tidak kamu minta**, atau telemetri.
- **Browser web** di dalam mizXplore.
- **Pengaturan untuk setiap preferensi**, atau **apa pun yang membuat mizXplore lebih lambat**.
- **Pull request**, sampai sekitar 1.0 (mengikuti upstream).

## Umpan balik

**Settings › About and updates › Report a problem** akan mengisi issue dengan
versi, pengaturan utama, dan baris log terbaru — dengan akun, komputer, server,
dan nama file yang sudah dihapus. Kalau mizXplore tidak mau jalan, log-nya ada
di `%LOCALAPPDATA%\mizXplore\mizxplore.log`. Ide dan koreksi kata juga diterima
sebagai [issue](https://github.com/septianwikrama2-lab/mizxplore/issues).

## Atribusi

mizXplore adalah fork dari **Arke** oleh **Koimsurai**
(https://github.com/Koimsurai/Arke, © 2026 Koimsurai), dilisensikan di bawah
**GNU Affero General Public License v3 only** — lisensi yang sama berlaku untuk
mizXplore. Lihat [LICENSE](LICENSE) dan [NOTICE](NOTICE).

Perubahan oleh Mizui Studio di rilis ini: ganti nama menjadi mizXplore
(`mizxplore.exe`, `MizuiStudio.mizXplore`), logo Ribbon Geometris Mizui Studio,
tema gelap Mizui sebagai default dengan aksen ungu `#8B5CF6`, folder pengaturan
`%APPDATA%\mizXplore`, layanan pencarian `MizXploreIndex`, ID installer/COM baru,
update checker upstream dimatikan, dan README/dokumentasi berbahasa Indonesia.
Nama crate internal (`arke-*`), nama environment variable `ARKE_*`, dan kunci
penandatanganan update upstream sengaja dipertahankan apa adanya (kunci upstream
tidak dipakai karena updater mati) — lihat `LAPORAN-MIZXPLORE.md` di paket rilis
untuk daftar lengkap yang diubah dan yang dipertahankan.

Terima kasih kepada Koimsurai dan para kontributor Arke — tanpa mereka,
mizXplore tidak ada.
