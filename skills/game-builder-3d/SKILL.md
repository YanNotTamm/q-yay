---
name: game-builder-3d
description: Build 3D browser games with an AI coding agent using OpenGame templates, MCP QA tools, headless Chrome tests, and MP4 trailers. Use for voxel, 3D, and vertical 9:16 game prototypes.
---

# Game Builder 3D

OpenGame (`nexu-io/opengame`, Apache 2.0) turns a coding agent into a 3D game studio: it supports many local coding agents, ships 25 remixable templates (3D, voxel, 9:16 vertical), and includes 12 MCP tools for automatic QA, headless Chrome testing, and MP4 trailer generation. The local software is free; agent and asset APIs use your own accounts.

## Workflow
1. Pick the closest template (genre, camera, orientation) before writing code; remix, do not start from a blank scene.
2. Blueprint first: core loop, controls, win/lose condition, asset list. One mechanic working beats five half-built.
3. Build in small passes; run the MCP QA and headless Chrome test after each pass, and visually inspect screenshots — a passing test is not proof it plays well.
4. Keep performance honest on integrated graphics: low-poly/voxel assets, capped draw calls, test on the weakest target machine.
5. Generate the MP4 trailer only after gameplay is verified; label AI-generated assets where required.
