#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$REPO_DIR/skills"

# Target directories across major AI coding agents
TARGETS=(
  "$HOME/.claude/skills"
  "$HOME/.codex/skills"
  "$HOME/.gemini/skills"
  "$HOME/.gemini/antigravity/skills"
  "$HOME/.cursor/skills"
  "$HOME/.windsurf/skills"
  "$HOME/.opencode/skills"
  "$HOME/.config/agents/skills"
)

WITH_VENDOR=0
SELECTED=()

show_help() {
  cat << 'EOF'
Penggunaan: ./install.sh [OPSI] [nama-skill...]

Opsi:
  --with-vendor   Unduh 20 repositori upstream di vendor-skills/ (shallow submodule)
  -h, --help      Tampilkan panduan bantuan ini

Contoh:
  ./install.sh
  ./install.sh supervibe-router lean-engineering-workflow vibe-coding-security-guard
  ./install.sh --with-vendor
EOF
}

for arg in "$@"; do
  case "$arg" in
    --with-vendor)
      WITH_VENDOR=1
      ;;
    -h|--help)
      show_help
      exit 0
      ;;
    *)
      SELECTED+=("$arg")
      ;;
  esac
done

install_skill() {
  local skill_name="$1"
  local skill_path="$SKILLS_SRC/$skill_name"
  if [ ! -f "$skill_path/SKILL.md" ]; then
    echo "[SKIP] Skill tidak ditemukan: $skill_name"
    return 0
  fi
  for target in "${TARGETS[@]}"; do
    mkdir -p "$target"
    ln -sfn "$skill_path" "$target/$skill_name"
  done
  echo "[OK] Linked $skill_name -> semua direktori AI coding agent"
}

if [ "$WITH_VENDOR" -eq 1 ]; then
  if [ -f "$REPO_DIR/.gitmodules" ]; then
    echo "[INFO] Menginisialisasi submodule vendor-skills/ (--depth 1)..."
    git -C "$REPO_DIR" submodule update --init --depth 1
  else
    echo "[SKIP] .gitmodules tidak ditemukan; lewati unduhan vendor-skills/."
  fi
fi

if [ ${#SELECTED[@]} -gt 0 ]; then
  for skill_name in "${SELECTED[@]}"; do
    install_skill "$skill_name"
  done
else
  for skill_path in "$SKILLS_SRC"/*/; do
    [ -d "$skill_path" ] || continue
    install_skill "$(basename "$skill_path")"
  done
fi

echo ""
echo "Selesai. SuperVibe Skill siap digunakan!"
echo 'Coba ketik ke agent kamu: "Pakai supervibe-router untuk bikin fitur X"'
