---
name: procedural-3d-sculta-workflow
description: Build, condition, rig, render, and export lightweight procedural 3D assets and animations for AI agents using the pure-Rust headless Sculta ecosystem (Sculta for CAD/mesh, Hullyeah for UV/retopology/collision, BoneDry for procedural rigging/animation, Jolteon for lighting/rendering; ~4-5 MB total) and route correctly to Three.js web viewers or Blender/Mixamo when artistic sculpting is required. Use whenever the user asks to generate 3D models, headless 3D animations, UV/collision prep, GLB/STEP/STL/3MF exports, or integrate sculta-mcp.
---

# Headless 3D Asset & Animation Pipeline (Sculta Ecosystem)

Build production-ready 3D models, UVs, collision hulls, procedural rigs, and QA renders without booting a ~1 GB Blender stack by orchestrating the lightweight pure-Rust **Wrong Systems (`wrong-nebula`)** pipeline (~4-5 MB total) via CLI/MCP/WASM, then handing `.glb` assets cleanly to Three.js or Blender when needed.

## Ekosistem 4 Modul Pure-Rust (~1 MB per Modul, Total ~4-5 MB)

Dirangkai otomatis lewat *Cross-Engine Goal Planner* (plus modul opsional `Clipen` untuk 2D vector CAD dan `RootCause` untuk procedural terrain/flora):

| Tahap | Modul | Ukuran | Peran Utama |
| :--- | :--- | :--- | :--- |
| **1** | **Sculta** | ~1.2-1.7 MB | Modeling 3D & B-rep CAD via *Sculta-Pipe* (`box \| bevel \| cut`), server MCP (`sculta-mcp`), validasi *watertight manifold*, ekspor `.glb`, `.step`, `.stl`, `.obj`, `.3mf`, `.svg` |
| **2** | **Hullyeah** | ~1.0 MB | *Mesh conditioning*, *pure-quad retopology*, *decimation*, **UV atlas / PBR baking**, dan **collision hull (`coacd_hull`)** untuk fisika game/simulasi |
| **3** | **BoneDry** | ~1.0 MB | *Skeletal rigging* tulang dan **animasi prosedural headless** tanpa membuka GUI Blender |
| **4** | **Jolteon** | ~1.0 MB | Pencahayaan dan *headless rendering* (PBR / *path-traced QA* untuk cek kualitas visual otomatis) |

## Routing 3D yang Tepat

| Kebutuhan User | Jalur Tool Utama | Alasan |
| :--- | :--- | :--- |
| **Part mekanik, casing, 3D print, CAD** | **Sculta** (`--strict` -> `.step` / `.3mf` / `.stl`) | Geometri presisi *watertight*, RAM 6-14 MB, nol GPU |
| **Aset 3D game/web lengkap (UV, fisika, rig prosedural)** | **Sculta -> Hullyeah -> BoneDry -> Jolteon** -> ekspor `.glb` | Pabrik aset 3D *headless* penuh ~4-5 MB, langsung siap dimuat ke **Three.js / React Three Fiber / `<model-viewer>`** atau game engine |
| **Sculpting organik bebas, animasi akting karakter detail, look-dev film studio** | **Blender / Mixamo** | Pipeline prosedural *headless* unggul di kecepatan & otomasi agen, tetapi sculpting artistik dan pengarahan animasi sinematik tetap lebih presisi di Blender GUI |

## Alur Kerja Implementasi (Generate -> Condition -> Rig -> QA -> Export)

1. **Siapkan runtime MCP / CLI**:
   - Sambungkan `npx -p sculta-3d sculta-mcp` (4 tool inti: `eval`, `inspect`, `tx`, `export`; skema ~900 token) atau install skill resminya lewat `npx skills add wrong-nebula/sculta` (atau biner native Rust / WASM `sculta-3d`).
2. **Rakit geometri dengan *Sculta-Pipe***:
   - Gunakan operasi berantai deklaratif (`box(40, 24, 20) | bevel(...) | shell(...) | cut(...)`) dengan *semantic selectors*, hindari manipulasi indeks vertex manual.
3. **Kondisikan mesh & animasi (opsional sesuai kebutuhan)**:
   - Jalankan **Hullyeah** bila butuh `uv_atlas()`, PBR baking, retopologi, atau `coacd_hull()` untuk kolisi fisika.
   - Jalankan **BoneDry** untuk rigging tulang dan animasi prosedural *headless* sebelum ekspor `.glb`.
4. **Wajib validasi manifold (`--strict`) & *Visual Self-Check* 4 sudut**:
   - Biarkan `--strict` aktif agar tidak ada mesh bolong; gunakan transaksi `tx` rollback jika boolean gagal.
   - Render preview ortografik 4 sudut (**`FRONT`**, **`SIDE`**, **`TOP`**, **`ISO`**) atau QA render via **Jolteon** untuk memverifikasi proporsi sebelum ekspor akhir.
5. **Ekspor & integrasikan ke web**:
   - **Web / Three.js / `<model-viewer>`**: ekspor `.glb` dengan sumbu `Y-up` (`--to-up y`) dan muat langsung ke Three.js/R3F untuk kontrol orbit, *scroll-driven animation*, atau playback animasi rig dari `BoneDry`.
   - **CAD / 3D Print**: ekspor `.step` (AP214), `.3mf`, atau `.stl` dengan satuan eksplisit (`--from-unit` / `--to-unit`).

## Gotchas (Jebakan Umum)

- **Menganggap hasil prosedural *headless* identik dengan sculpting artistik Blender**: Pipeline 4 modul Rust sangat ideal untuk otomasi agen, aset hard-surface/prosedural, dan animasi web/game ringan; untuk karakter organik berdetail tinggi atau film sinematik, tetap arahkan ke Blender + Mixamo.
- **Kepatuhan lisensi GPL-3.0**: Repositori `wrong-nebula/sculta` berlisensi **GPL-3.0**. Aman dipakai sebagai CLI/MCP tool internal saat development, tetapi cek kewajiban GPL-3.0 sebelum menanamkan binari/WASM-nya di dalam produk *closed-source* yang didistribusikan.
- **Mematikan `--strict` sembarangan**: Exit code `3` menandakan mesh gagal validasi *manifold* (berpotensi bolong di slicer/engine). Perbaiki operasi boolean atau rollback lewat `tx` daripada memaksa `--no-strict`.
- **Salah sumbu atas (*Y-up* vs *Z-up*) saat masuk Three.js**: CAD memakai `Z-up`, sedangkan glTF/Three.js memakai `Y-up`. Selalu konversi axis (`--from-up` / `--to-up`) sebelum ekspor `.glb` agar objek tidak rebah di browser.
