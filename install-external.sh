#!/usr/bin/env bash
set -euo pipefail

cat << 'EOF'
Q-Yay - External Skills, Tools & MCP Installer Guide
===============================================================
Pasang hanya yang dibutuhkan (prinsip anti-bloat: maksimal 1 per kategori).
Selalu baca SKILL.md dan LICENSE repositori sumber sebelum memasang.

1. Engineering & Agent Workflow Skills:
   npx skills add obra/superpowers
   npx skills add mattpocock/skills
   npx skills add DietrichGebert/ponytail
   npx skills add JuliusBrussee/caveman
   npx skills add blader/humanizer
   npx skills add mankidev/antialgorithm
   npx skills add cursor/plugins
   npx skills add thedotmack/claude-mem
   npx antislop-ai

2. UI/UX, Scroll & Visual Skills:
   npx skills add nextlevelbuilder/ui-ux-pro-max-skill
   npx skills add MengTo/Skills --skill cinematic-scroll-storytelling
   git clone https://github.com/scrolltide/ai-studio-skill.git
   git clone https://github.com/Aaryan1524/Visualize.git ~/.claude/skills/visualize
   git clone https://github.com/loktar00/sprite-stacking.git

3. 3D Pipeline, Video Shorts & Video Transcripts:
   npx skills add wrong-nebula/sculta
   npx -p sculta-3d sculta-mcp
   git clone https://github.com/fahniazz/claude-shorts-skills.git
   npx skills add Mira-AI-Tools/mira-skill

4. Auth, Codebase Indexing, Browser QA & Security Tools:
   npx skills add better-auth/skills
   npx @colbymchenry/codegraph install
   npx skills add BehiSecc/VibeSec-Skill
   npx skills add lackeyjb/playwright-skill
   npx skills add vercel-labs/agent-browser
   npx @playwright/mcp@latest
   git clone https://github.com/openhackai/openhack.git

5. Social Media Distribution & Content Pipeline:
   npx skills add gitroomhq/postiz-agent
   npm install -g postiz
   git clone https://github.com/gitroomhq/postiz-content-skills.git
EOF
