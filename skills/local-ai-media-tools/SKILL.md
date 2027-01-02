---
name: local-ai-media-tools
description: Free local AI media tools (WanGP, Forma, NeonClipping, Reanimate, OpenMotion, Render Anything) and motion pipelines with honest GPU/VRAM requirements.
---

# Local AI Media Tools

Curated catalog and workflow guide for free, open-source, or local-first AI media, motion-graphics, and headless 3D tools. Verify license, OS/RAM requirements, and free-tier status before installing or committing to a pipeline—star counts and hosted free tiers change quickly.

## Core Local AI Media Engines

- **WanGP** (`deepbeepmeep/WanGP`): Free 5-in-1 local alternative to hosted AI video tools—generates video, images, music, 3D assets, and interactive 3D worlds using models such as Wan 2.2, MiniMax H3, Flux, and LTX, with a built-in AI director and MCP integration for coding agents.
  - **Honest hardware requirements**: Requires a local GPU (NVIDIA or AMD RDNA). ~4 GB VRAM minimum, ~6 GB for 1080p video, ~8 GB for 3D worlds. CPU-only machines cannot run it meaningfully.
  - **Install & license**: One-click Windows installer, Pinokio, or Docker (audit before installing; pin versions). Free for personal/work use; do not resell as a SaaS.
- **Forma** (`wrong-nebula/forma`): Pure-Rust headless Blender for AI agents (< 2 MB), far faster than GUI Blender for scripted 3D.
- **NeonClipping** (`iamajmeena/neonclipping`): Free local OpusClip alternative; converts a YouTube link into 9:16 subtitled clips in ~2 minutes (requires Python + FFmpeg).
- **Reanimate** (`NiazMorshed2007/reanimate`, MIT): Deconstructs a website animation from a link or MP4 into clean code, verifying frame by frame (requires Claude Code + Bun on macOS/Linux).
- **OpenMotion** (`openmotion.design`): Text-to-motion-video keeping output as an editable canvas/timeline scene before exporting MP4 (free while in development via existing Claude Code/Codex subscription—re-check status before depending on it).
- **Render Anything** (`shinyobjectz/raea`, FSL-1.1-ALv2): Local videos, ads, motion graphics, and games without an account; ships a bundled agent skill.

## Automated Motion-Video Pipeline (Agent + Low-Cost Model)

Proven setup for automated motion video: an agent CLI (e.g., OpenCode on a free tier) driving **HyperFrames + GSAP + FFmpeg + Whisper** skills, with a TTS API key stored in `.env` for narration.

- **Folder structure**: `referensi/` (references), `footage/` (source clips), `hasil/` (output).
- **Control files**: `workflow.md` locks production steps; `design.md` locks visual style so every render stays consistent.
- **Secrets & quotas**: Store keys strictly in `.env` (never chat or git). Free model tiers carry daily quotas and trimmed context (e.g., DeepSeek V4.1 Flash inside OpenCode offers ~200K served context, not full 1M, and limited-time free access—verify current terms first).

## Motion-Graphics & 3D Libraries (Pick by Style)

Concrete libraries to evaluate and audit before installing:

- **Three.js**: Real-time WebGL 3D with programmable camera flights.
- **React Three Rapier**: Physics simulation (`g = 9.8 m/s²`, computed rather than faked).
- **React Postprocessing**: Glow, bloom, and depth-of-field blur for cinematic passes.
- **p5.js**: Generative 2D animation starter kits (including emotion-driven motion presets).
- **Blender MCP**: Conversational control over Blender scenes.
- **librosa** (Python): Beat/BPM extraction so video cuts land on the music grid.

Additional community repo categories to search/audit before adopting (verify exact repo URLs and licenses first—do not guess unverified names): style wardrobes (~99 named color/texture/light/camera rules), `pixelfx`-style retro pixel snippet packs, curated video prompt packs, and product-promo shot-recipe libraries (~124 samples).

## Companion Local Utilities (Non-Media)

Listed here for solo-builder local setups; verify relevance and audit before installing:

- **Firecrawl Local**: Single Rust binary scraper/crawler/mapper with PDF parsing (no Docker/DB/queue; claims ~100 pages in ~550 ms, ~11 MB idle). Requires Rust + C compiler; search defaults to cloud unless disabled manually. Connects via MCP.
- **PhoneBox** (`ersinkoc/phonebox`): Turns a spare Android 5+ phone into a cloud-free Stream Deck over USB/Wi-Fi (153 widgets, PC & coding-agent monitoring).
- **Yogurt** (`FrigadeHQ/yogurt`): Local AI meeting notes with no bot joining the call (~8 GB RAM minimum).
- **Notable agent plugins (audit individually)**: Superpowers (spec-first + review), Claude BugHunter (85 bug-report skills, authorized audits only), Diagram Design (54 HTML+SVG diagram types), App Store Compliance (128 rejection patterns), CLI-Anything (wrap Blender/GIMP/OBS as agent-drivable CLIs).

## Workflow

1. Check GPU/VRAM/RAM/OS first; pick model size to fit hardware, not the largest available.
2. Start with a short, low-resolution test render; verify motion and visual quality before long jobs.
3. Drive generations through MCP or scripted CLIs; record prompts, seeds, and settings per output.
4. Label AI-generated media honestly where platform or client rules require; never fabricate real people or events.

## Gotchas

- **Drifting free tiers & star counts**: Re-check current license and free-tier availability before building recurring pipelines around hosted free models or "free in beta" apps.
- **Hidden cloud defaults**: Tools advertised as "local" (e.g., Firecrawl Local search) may default to cloud endpoints—disable explicitly for air-gapped or private runs.
- **Unverified third-party repos**: Always inspect install scripts and licenses before running one-click installers or agent plugins.
