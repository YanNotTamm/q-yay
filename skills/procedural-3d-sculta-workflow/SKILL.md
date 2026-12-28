---
name: procedural-3d-sculta-workflow
description: Build, condition, rig, render, and export lightweight procedural 3D assets and animations for AI agents using the pure-Rust headless Sculta ecosystem (Sculta for CAD/mesh, Hullyeah for UV/retopology/collision, BoneDry for procedural rigging/animation, Jolteon for lighting/rendering; ~4-5 MB total) and route correctly to Three.js web viewers or Blender/Mixamo when artistic sculpting is required. Use whenever the user asks to generate 3D models, headless 3D animations, UV/collision prep, GLB/STEP/STL/3MF exports, or integrate sculta-mcp.
---

# Headless 3D Asset & Animation Pipeline (Sculta Ecosystem)

Build production-ready 3D models, UVs, collision hulls, procedural rigs, and QA renders without booting a ~1 GB Blender stack by orchestrating the lightweight pure-Rust **Wrong Systems (`wrong-nebula`)** pipeline (~4-5 MB total) via CLI/MCP/WASM, then handing `.glb` assets cleanly to Three.js or Blender when needed.

## 4-Module Pure-Rust Ecosystem (~1 MB Each, ~4-5 MB Total)

Chained automatically via the *Cross-Engine Goal Planner* (plus optional `Clipen` for 2D vector CAD and `RootCause` for procedural terrain/flora):

| Stage | Module | Size | Primary Role |
| :--- | :--- | :--- | :--- |
| **1** | **Sculta** | ~1.2-1.7 MB | 3D modeling & B-rep CAD via *Sculta-Pipe* (`box \| bevel \| cut`), MCP server (`sculta-mcp`), watertight manifold validation, exports `.glb`, `.step`, `.stl`, `.obj`, `.3mf`, `.svg` |
| **2** | **Hullyeah** | ~1.0 MB | Mesh conditioning, pure-quad retopology, decimation, **UV atlas / PBR baking**, and **collision hulls (`coacd_hull`)** for game/sim physics |
| **3** | **BoneDry** | ~1.0 MB | Skeletal rigging and **headless procedural animation** without opening a Blender GUI |
| **4** | **Jolteon** | ~1.0 MB | Lighting and headless rendering (PBR / *path-traced QA* for automated visual inspection) |

## Right 3D Tool Routing

| User Need | Primary Pipeline | Rationale |
| :--- | :--- | :--- |
| **Mechanical parts, enclosures, 3D printing, CAD** | **Sculta** (`--strict` -> `.step` / `.3mf` / `.stl`) | Precision watertight geometry, `6-14 MB` RAM, zero GPU needed |
| **Full game/web 3D assets (UVs, physics, procedural rig)** | **Sculta -> Hullyeah -> BoneDry -> Jolteon** -> `.glb` export | Full headless 3D asset factory (`~4-5 MB`), ready directly for **Three.js / React Three Fiber / `<model-viewer>`** or game engines |
| **Organic freeform sculpting, expressive character acting, film look-dev** | **Blender / Mixamo** | Headless procedural excels at speed & agent automation; artistic sculpting and cinematic direction still shine in Blender GUI |

## Implementation Workflow (Generate -> Condition -> Rig -> QA -> Export)

1. **Set up MCP / CLI runtime**:
   - Wire `npx -p sculta-3d sculta-mcp` (4 core tools: `eval`, `inspect`, `tx`, `export`; `~900` token schema) or install the official skill via `npx skills add wrong-nebula/sculta` (or native Rust binary / WASM `sculta-3d`).
2. **Compose geometry with *Sculta-Pipe***:
   - Chain declarative operations (`box(40, 24, 20) | bevel(...) | shell(...) | cut(...)`) with semantic selectors; avoid manual vertex-index manipulation.
3. **Condition mesh & animate (as needed)**:
   - Run **Hullyeah** for `uv_atlas()`, PBR baking, retopology, or `coacd_hull()` physics collision hulls.
   - Run **BoneDry** for skeletal rigging and headless procedural animations before `.glb` export.
4. **Enforce manifold validation (`--strict`) & 4-angle visual self-check**:
   - Keep `--strict` enabled to block non-manifold meshes; use `tx` rollback when a boolean fails.
   - Render 4 orthographic previews (**`FRONT`**, **`SIDE`**, **`TOP`**, **`ISO`**) or **Jolteon** QA renders to verify proportions before final export.
5. **Export & integrate into web**:
   - **Web / Three.js / `<model-viewer>`**: export `.glb` in `Y-up` (`--to-up y`) and load directly in Three.js/R3F for orbit controls, scroll-driven motion, or `BoneDry` rig playback.
   - **CAD / 3D Print**: export `.step` (AP214), `.3mf`, or `.stl` with explicit units (`--from-unit` / `--to-unit`).

## Gotchas

- **Expecting headless procedural output to match artistic Blender sculpting**: The 4-module Rust pipeline excels at agent automation, hard-surface/procedural assets, and lightweight web/game animation; route detailed organic characters and cinematic films to Blender + Mixamo.
- **GPL-3.0 license compliance**: `wrong-nebula/sculta` is licensed under **GPL-3.0**. Safe as an internal CLI/MCP dev tool; verify GPL-3.0 obligations before embedding its binary/WASM inside a distributed closed-source product.
- **Disabling `--strict` blindly**: Exit code `3` indicates a non-manifold mesh (likely holes in slicers/engines). Fix the boolean or roll back via `tx` instead of forcing `--no-strict`.
- **Axis mismatch (`Y-up` vs `Z-up`) in Three.js**: CAD uses `Z-up` while glTF/Three.js uses `Y-up`. Always convert axes (`--from-up` / `--to-up`) before exporting `.glb` so models do not tip sideways in browsers.
