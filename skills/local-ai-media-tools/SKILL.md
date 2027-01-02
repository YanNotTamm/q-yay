---
name: local-ai-media-tools
description: Free local AI media tools: video/image generation, headless 3D, phone control decks, local meeting notes, and automatic clipping, with honest hardware requirements. Use when planning local AI media work.
---

# Local AI Media Tools

Free, open-source local alternative to hosted AI video tools (repo: `deepbeepmeep/WanGP`). One app for video, images, music, 3D assets, and interactive 3D worlds, with models such as Wan 2.2, MiniMax H3, Flux, and LTX, a built-in AI director, and MCP integration for coding agents.

## Honest requirements
- Needs a local GPU (NVIDIA or AMD RDNA). About 4 GB VRAM minimum to run, ~6 GB for 1080p video, ~8 GB for 3D worlds. A CPU-only machine cannot use it meaningfully.
- Install routes: one-click Windows installer, Pinokio, or Docker. Audit before installing; pin versions.
- Licence: free for personal and work use; do not resell it as a SaaS.

## Related Free Local Tools
- **Forma** (`wrong-nebula/forma`): pure-Rust headless Blender for AI agents, under 2 MB, much faster than GUI Blender for scripted 3D.
- **PhoneBox** (`ersinkoc/phonebox`): turns a spare Android 5+ phone into a Stream Deck over USB/Wi-Fi, no cloud, 153 widgets, can monitor PC and coding agents.
- **Yogurt** (`FrigadeHQ/yogurt`): fully local AI meeting notes, no bot joining the call; needs about 8 GB RAM minimum.
- **NeonClipping** (`iamajmeena/neonclipping`): free local OpusClip alternative; paste a YouTube link, get 9:16 subtitled clips in about 2 minutes; needs Python + FFmpeg.
Check each repo's OS/RAM requirements and audit before installing; star counts in posts age quickly.

## More Free Local/Agent Tools
- **Firecrawl Local**: single Rust binary scraper/crawler/mapper with PDF parsing, no Docker/database/queue; claims 100 pages in ~550 ms and ~11 MB idle. Needs Rust + C compiler to install; search defaults to the cloud unless disabled manually — turn it off for true local use. Connects as MCP to coding agents.
- **Agent plugins worth knowing:** Superpowers (spec-first, sub-agent review instead of coding immediately), Claude BugHunter (85 skills from real bug reports, authorized audits only), Diagram Design (54 HTML+SVG diagram types in brand colours/fonts), App Store Compliance (128 rejection patterns checked before Apple/Google submission), CLI-Anything (turn Blender/GIMP/OBS into agent-drivable CLIs).
- **Reanimate** (`NiazMorshed2007/reanimate`, MIT, needs Claude Code + Bun on macOS/Linux): deconstructs a website animation from a link or MP4 into clean code, verifying frame by frame until it matches.

## Motion-Video Pipeline (agent + free model)
A proven low-cost setup for automated motion video: an agent CLI (e.g. OpenCode with a free model tier) driving HyperFrames + GSAP + FFmpeg + Whisper skills, with a TTS API key in `.env` for narration.
- Three folders: `referensi/` (references), `footage/` (source clips), `hasil/` (output).
- `workflow.md` fixes the production steps; `design.md` fixes the visual style so every video stays consistent.
- Secrets live in `.env` only, never in chat or the repo. Free model tiers have daily quotas and context limits — plan renders around them.
- Example free tier: DeepSeek V4.1 Flash inside OpenCode, free for a limited time; the provider states data is not used for training, but served context is about 200K tokens, not the full 1M. Always check whether a free tier is still free before building a workflow on it.

- **OpenMotion** (openmotion.design): text-to-motion-video where the result stays an editable scene on a canvas and timeline instead of a locked render; export to MP4 when it fits. Free while in development, running through your existing Claude Code/Codex subscription — free status can change, check first.

- **Render Anything** (`shinyobjectz/raea`, FSL-1.1-ALv2): makes videos, ads, motion graphics, and games on your own computer, free, no account. Agents that can run commands learn it from the bundled skill.

- **Motion-graphics repos for coding agents (10):** a style wardrobe with ~99 named styles and rules for colour, texture, light, and camera movement; three.js for real 3D with a flying camera; pixelfx for retro game/pixel effects from small code snippets; Blender MCP to drive Blender by conversation; a prompt pack of proven video prompts to learn from; a p5.js animation starter kit with callable emotions; React Three Rapier for real physics (g = 9.8 m/s², computed not faked); React Postprocessing for glow and depth blur so the same scene feels cinematic; librosa (Python) to read beats/BPM so cuts land on the music; and a shot-recipes library (~124 samples) for product-promo shots. Pick by style needed, audit before installing, verify output frame by frame.

## Workflow
1. Check GPU/VRAM first; pick model size to fit, not the biggest available.
2. Start with a short low-resolution test generation; verify motion and likeness with your own eyes before long renders.
3. Use the MCP integration to drive generations from the agent; keep prompts, seeds, and settings recorded per output.
4. Keep generated media honest: label AI-generated content where the platform or client requires it; never fake real people or events.
