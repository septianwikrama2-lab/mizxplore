# mizXplore

**mizXplore** adalah file explorer Windows dari **Mizui Studio** — fork dari
[Arke](https://github.com/Koimsurai/Arke) (Rust, GPU-rendered, AGPL-3.0-only),
di-rebrand dengan logo Ribbon Geometris dan tema Mizui.

Repo ini **bukan** berisi source lengkap mizXplore. Isinya adalah patch
rebrand di atas Arke 0.12.3 + workflow build Windows. Alasannya: source
lengkap (1.122 file, termasuk aset binary) tidak bisa di-push lewat
konektor GitHub yang tersedia; patch teks jauh lebih kecil dan bisa
diverifikasi.

## Cara kerja build

Workflow `.github/workflows/mizxplore-windows.yml` (jalan otomatis tiap push
ke `main`, atau manual dari tab Actions → Run workflow):

1. Checkout repo ini.
2. Clone upstream Arke di commit `588f3303` (rilis 0.12.3).
3. Apply `patches/mizxplore-01.patch` … `mizxplore-04.patch` secara berurutan.
4. Hapus ikon lama Arke, lalu jalankan `cargo run -p genicon` — tool bawaan
   Arke/mizXplore yang me-render ulang `mizxplore.ico`, `mizxplore-32.png`,
   `mizxplore-96.png`, dan `installer/wizard-*.bmp` dari SVG Ribbon
   (`crates/app/assets/brand/mizxplore.svg`, ikut di dalam patch).
5. `cargo nextest run --workspace` (tes), lalu
   `cargo xtask build stable --arch x64` (exe + installer Inno Setup).
6. Upload artifact `mizxplore-windows-x64` (isi `dist/`, retensi 90 hari).

Hasil build **unsigned** — SmartScreen bisa memperingatkan saat pertama kali
dijalankan.

## Build lokal (Windows)

```powershell
git clone https://github.com/Koimsurai/Arke.git arke
cd arke
git checkout 588f33030525c7ff498f680277058dc86e836eb7
# apply patch dari repo ini, lalu:
git apply ..\mizxplore\patches\mizxplore-01.patch
git apply ..\mizxplore\patches\mizxplore-02.patch
git apply ..\mizxplore\patches\mizxplore-03.patch
git apply ..\mizxplore\patches\mizxplore-04.patch
Remove-Item crates\app\assets\brand\arke-32.png, crates\app\assets\brand\arke-96.png, crates\app\assets\brand\arke.ico
cargo run -p genicon
cargo nextest run --workspace
cargo xtask build stable --arch x64
```

Butuh Windows 10/11, MSVC build tools, rustup, dan Inno Setup 6.7.4+
(untuk installer).

## Isi repo

| File | Isi |
| --- | --- |
| `patches/mizxplore-01..04.patch` | Diff kumulatif Arke 0.12.3 → mizXplore 0.12.3 (426 file teks, ~1,5 MB). Sudah diverifikasi apply bersih ke checkout pristine Arke 0.12.3 — hasil akhirnya identik dengan fork, kecuali 14 aset binary yang di-regenerate `genicon` + `mizxplore-256.png` (tidak dipakai kode, ikut di-generate dari SVG). |
| `README-MIZXPLORE.md` | README produk mizXplore (Bahasa Indonesia). |
| `.github/workflows/mizxplore-windows.yml` | Workflow build Windows. |
| `scripts/apply-patches.sh` | Script yang dipakai workflow: apply patch + hapus ikon lama + `genicon`. |

## Yang diubah dari Arke

- Nama tampil `Arke` → **mizXplore**, exe `mizxplore.exe`, config
  `%APPDATA%\mizXplore`, App ID `MizuiStudio.mizXplore`.
- Logo Ribbon Geometris Mizui Studio; tema Mizui (gelap `#0E0B14`, ungu
  `#8B5CF6`, cyan `#67E8F9`) jadi default; tema lama tetap bisa dipilih.
- Updater Arke dimatikan (`release.toml` kosong) — mizXplore tidak pernah
  mengecek atau mengunduh build Arke.
- Nama crate internal `arke-*` dan env var `ARKE_*` dipertahankan (internal
  saja, tidak terlihat pengguna) supaya risiko build minimal.

## Atribusi & lisensi

mizXplore adalah fork dari **Arke oleh Koimsurai**, dilisensikan
**AGPL-3.0-only** — lisensi dan atribusi upstream dipertahankan
(`LICENSE`, `NOTICE`, `THIRD_PARTY_LICENSES.md` di dalam patch; baris
atribusi fork di halaman About aplikasi). Source hasil modifikasi tersedia
di repo ini (patch) sesuai AGPL.

Laporan rebrand lengkap: `LAPORAN-MIZXPLORE.md` di paket
`MizXplore-Complete.zip` (lihat rilis/fork lokal).
