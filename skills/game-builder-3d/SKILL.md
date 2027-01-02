---
name: game-builder-3d
description: Build 3D, voxel, and 9:16 browser game prototypes with OpenGame templates, MCP QA tools, headless Chrome tests, and MP4 trailers.
---

# Game Builder 3D

Build playable 3D browser games using **OpenGame** (`nexu-io/opengame`, Apache-2.0), which turns a coding agent into a lightweight 3D game studio: 25 remixable templates (3D, voxel, 9:16 vertical), 12 MCP tools for automated QA, headless Chrome testing, and MP4 trailer generation.

## When to Use (and When Not to Use)

- **Use** for playable browser game prototypes (3D, voxel, arcade, or vertical 9:16 web games) that benefit from remixable templates, automated QA loops, and trailer output.
- **Skip** for standalone procedural 3D assets, CAD parts, or static WebGL product showcases (use `../procedural-3d-sculta-workflow/SKILL.md`).

## Setup & Upstream Reference

- **Repository**: `https://github.com/nexu-io/opengame` (Apache-2.0). Always inspect the repo's README and setup scripts before installing.
- **Cost boundary**: Local OpenGame software is free and open source; coding-agent subscriptions and optional asset-generation APIs use your own accounts and quotas.

## Workflow

1. **Pick the closest template first**: Match genre, camera, and orientation (`16:9` vs `9:16` vertical) and remix—never start from a blank scene.
2. **Blueprint before code**: Define core loop, controls, win/lose condition, and minimal asset list. One working mechanic beats five half-built systems.
3. **Build in small verified passes**: Run the MCP QA tools and headless Chrome tests after each pass, then **visually inspect screenshots**—a green automated test alone does not prove gameplay feels right.
4. **Stay honest on integrated GPUs**: Favor low-poly/voxel geometry, cap draw calls and pixel ratio, and test on the weakest target device (plus phone touch layout for 9:16).
5. **Trailer last**: Generate the MP4 trailer only after gameplay, controls, and HUD are verified; label AI-generated assets where required.

## Gotchas

- **Passing tests vs. playable game**: Headless Chrome catches console errors and load regressions, not awkward camera angles, broken hitboxes, or dead controls—always playtest visually.
- **Mobile 9:16 ergonomics**: Keep thumb controls clear of browser chrome and safe-area insets; lock scroll/zoom (`touch-action: none`) on active play canvases.
- **Unbounded particle/shadow load**: Real-time shadows, bloom, and huge texture maps destroy frame rate on laptops and phones—profile FPS before adding polish.
