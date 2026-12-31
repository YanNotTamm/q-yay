#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$REPO_DIR/skills"
ROUTER_POINTER_FILE="$SKILLS_SRC/q-yay-router/.q-yay-root"

# Format: "<parent_dir>|<skills_dir>"
AGENT_ENTRIES=(
  "$HOME/.claude|$HOME/.claude/skills"
  "$HOME/.codex|$HOME/.codex/skills"
  "$HOME/.gemini|$HOME/.gemini/skills"
  "$HOME/.gemini/config|$HOME/.gemini/config/skills"
  "$HOME/.gemini/antigravity|$HOME/.gemini/antigravity/skills"
  "$HOME/.cursor|$HOME/.cursor/skills"
  "$HOME/.windsurf|$HOME/.windsurf/skills"
  "$HOME/.codeium/windsurf|$HOME/.codeium/windsurf/skills"
  "$HOME/.opencode|$HOME/.opencode/skills"
  "$HOME/.config/opencode|$HOME/.config/opencode/skills"
  "$HOME/.copilot|$HOME/.copilot/skills"
  "$HOME/.agents|$HOME/.agents/skills"
  "$HOME/.config/agents|$HOME/.config/agents/skills"
)

LANG_CODE="${QYAY_LANG:-}"
LANG_EXPLICIT=0
if [ "$LANG_CODE" = "en" ] || [ "$LANG_CODE" = "id" ]; then
  LANG_EXPLICIT=1
else
  LANG_CODE="en"
fi

WIZARD_MODE=0
YES_MODE=0
WITH_VENDOR=0
COPY_MODE=0
ROUTER_ONLY=0
ALL_AGENTS=0
UNINSTALL=0
UPDATE_MODE=0
LIST_MODE=0
SHOW_EXTERNAL=0
SHOW_HELP=0
PROJECT_DIR=""
SELECTED=()

msg() {
  local key="$1"
  local arg1="${2:-}"
  local arg2="${3:-}"
  local arg3="${4:-}"

  if [ "$LANG_CODE" = "id" ]; then
    case "$key" in
      banner) echo "Q-Yay (Quality Your Agents Yield) - Wizard Installer" ;;
      list_header) echo "Q-Yay Skills ($arg1 total):" ;;
      ext_missing) echo "[SKIP] install-external.sh tidak ditemukan." ;;
      wizard_mode_header) echo "Pilih mode instalasi:" ;;
      wizard_mode_1) echo "  [1] Router Saja - semua skill tetap bisa dipanggil (Direkomendasikan, paling hemat konteks)" ;;
      wizard_mode_2) echo "  [2] Semua skill inti ($arg1 skill)" ;;
      wizard_mode_3) echo "  [3] Pilih skill tertentu" ;;
      wizard_mode_4) echo "  [4] Uninstall Q-Yay" ;;
      wizard_mode_5) echo "  [5] Update Q-Yay (git pull + sinkron skill baru)" ;;
      wizard_choice_prompt) printf "Pilihan [1-5] (default 1): " ;;
      wizard_invalid_choice) echo "[WARN] Pilihan tidak valid; memakai default [1] Router Saja." ;;
      wizard_pick_prompt) printf "Masukkan nomor atau nama skill (pisahkan koma atau spasi, contoh: 1,14,15): " ;;
      wizard_no_valid_skills) echo "[ERROR] Tidak ada skill valid yang dipilih. Batal." ;;
      wizard_vendor_prompt) printf "Sekalian unduh 21 repo upstream ke vendor-skills/ (--depth 1)? [y/N]: " ;;
      update_pull) echo "[INFO] Menarik pembaruan terbaru Q-Yay (git pull --ff-only)..." ;;
      update_not_git) echo "[ERROR] Folder ini bukan repositori Git. Clone https://github.com/YanNotTamm/q-yay.git untuk memakai --update." ;;
      update_keep_router) echo "[INFO] Terdeteksi mode Zero-Bloat sebelumnya; mempertahankan --router-only." ;;
      update_keep_vendor) echo "[INFO] Terdeteksi vendor-skills/ aktif; sekalian memperbarui submodule." ;;
      active_targets) echo "[INFO] Target aktif ($arg1):" ;;
      init_vendor) echo "[INFO] Menginisialisasi submodule vendor-skills/ (--depth 1)..." ;;
      vendor_fallback) echo "[WARN] Checkout shallow submodule yang dipin gagal; mencoba ulang dengan versi terbaru (--remote --depth 1 --force)..." ;;
      vendor_warn_continue) echo "[WARN] Sebagian submodule vendor-skills/ gagal diunduh; melanjutkan pemasangan skill inti Q-Yay." ;;
      no_gitmodules) echo "[SKIP] .gitmodules tidak ditemukan; lewati unduhan vendor-skills/." ;;
      skill_missing) echo "[SKIP] Skill tidak ditemukan: $arg1" ;;
      install_ok) echo "[OK] $arg1 $arg2 -> $arg3 target" ;;
      uninstall_ok) echo "[OK] Uninstall selesai. $arg1 entri Q-Yay dihapus dari $arg2 target." ;;
      zero_bloat_active) echo "[INFO] Mode Zero-Bloat aktif: hanya q-yay-router terpasang (.q-yay-root -> $arg1)." ;;
      done_header) echo "Selesai. Q-Yay (Quality Your Agents Yield) siap digunakan!" ;;
      done_hint) echo 'Coba ketik ke agent kamu: "Pakai q-yay-router untuk bikin fitur X"' ;;
      err_lang) echo "[ERROR] --lang hanya menerima 'en' atau 'id'." ;;
      err_project) echo "[ERROR] --project membutuhkan path direktori." ;;
    esac
  else
    case "$key" in
      banner) echo "Q-Yay (Quality Your Agents Yield) - Installer Wizard" ;;
      list_header) echo "Q-Yay Skills ($arg1 total):" ;;
      ext_missing) echo "[SKIP] install-external.sh not found." ;;
      wizard_mode_header) echo "Select install mode:" ;;
      wizard_mode_1) echo "  [1] Router Only - every skill stays callable (Recommended, leanest context)" ;;
      wizard_mode_2) echo "  [2] All core skills ($arg1 skills)" ;;
      wizard_mode_3) echo "  [3] Pick specific skills" ;;
      wizard_mode_4) echo "  [4] Uninstall Q-Yay" ;;
      wizard_mode_5) echo "  [5] Update Q-Yay (git pull + sync new skills)" ;;
      wizard_choice_prompt) printf "Choice [1-5] (default 1): " ;;
      wizard_invalid_choice) echo "[WARN] Invalid choice; defaulting to [1] Router Only." ;;
      wizard_pick_prompt) printf "Enter skill numbers or names (comma or space separated, e.g. 1,14,15): " ;;
      wizard_no_valid_skills) echo "[ERROR] No valid skills selected. Aborting." ;;
      wizard_vendor_prompt) printf "Also fetch 21 upstream repos into vendor-skills/ (--depth 1)? [y/N]: " ;;
      update_pull) echo "[INFO] Pulling latest Q-Yay updates (git pull --ff-only)..." ;;
      update_not_git) echo "[ERROR] Not a Git repository. Clone https://github.com/YanNotTamm/q-yay.git to use --update." ;;
      update_keep_router) echo "[INFO] Existing Zero-Bloat install detected; keeping --router-only mode." ;;
      update_keep_vendor) echo "[INFO] Initialized vendor-skills/ detected; updating submodules too." ;;
      active_targets) echo "[INFO] Active targets ($arg1):" ;;
      init_vendor) echo "[INFO] Initializing vendor-skills/ submodules (--depth 1)..." ;;
      vendor_fallback) echo "[WARN] Shallow pinned submodule checkout failed; retrying with latest shallow tip (--remote --depth 1 --force)..." ;;
      vendor_warn_continue) echo "[WARN] Some vendor-skills/ submodules failed to download; continuing with core Q-Yay skills." ;;
      no_gitmodules) echo "[SKIP] .gitmodules not found; skipping vendor-skills/ download." ;;
      skill_missing) echo "[SKIP] Skill not found: $arg1" ;;
      install_ok) echo "[OK] $arg1 $arg2 -> $arg3 target(s)" ;;
      uninstall_ok) echo "[OK] Uninstall complete. Removed $arg1 Q-Yay entries from $arg2 target(s)." ;;
      zero_bloat_active) echo "[INFO] Zero-Bloat mode active: only q-yay-router installed (.q-yay-root -> $arg1)." ;;
      done_header) echo "Done. Q-Yay (Quality Your Agents Yield) is ready!" ;;
      done_hint) echo 'Try telling your agent: "Use q-yay-router to build feature X"' ;;
      err_lang) echo "[ERROR] --lang accepts only 'en' or 'id'." ;;
      err_project) echo "[ERROR] --project requires a directory path." ;;
    esac
  fi
}

show_help() {
  msg banner
  echo ""
  if [ "$LANG_CODE" = "id" ]; then
    cat << 'EOF'
Penggunaan: ./install.sh [OPSI] [nama-skill...]

Opsi:
  --wizard, -i       Jalankan wizard interaktif EN/ID
  --lang <en|id>     Pilih bahasa (en = English, id = Bahasa Indonesia; atau QYAY_LANG)
  -y, --yes          Lewati wizard interaktif dan langsung pasang seluruh skill
  --router-only      Mode Zero-Bloat: pasang HANYA q-yay-router (hapus skill saudara Q-Yay di target)
  --project <dir>    Pasang ke <dir>/.agents/skills (khusus satu proyek)
  --with-vendor      Unduh 21 repositori upstream di vendor-skills/ (shallow submodule)
  --all-agents       Paksa buat & pasang ke seluruh 13 direktori agent global
  --copy             Salin folder alih-alih membuat symlink
  --update           Tarik pembaruan terbaru (git pull --ff-only) & sinkronkan skill/submodule baru
  --uninstall        Hapus hanya skill Q-Yay dari direktori target (tanpa menyentuh skill lain)
  --list             Tampilkan daftar seluruh skill Q-Yay dan keluar
  --show-external    Tampilkan panduan instalasi tool & MCP eksternal (install-external.sh)
  -h, --help         Tampilkan panduan bantuan ini

Contoh:
  ./install.sh
  ./install.sh --wizard
  ./install.sh --lang id --router-only
  ./install.sh --project /path/to/my-app --router-only
  ./install.sh q-yay-router lean-engineering-workflow vibe-coding-security-guard
  ./install.sh --uninstall
EOF
  else
    cat << 'EOF'
Usage: ./install.sh [OPTIONS] [skill-name...]

Options:
  --wizard, -i       Launch interactive EN/ID setup wizard
  --lang <en|id>     Set language (English or Bahasa Indonesia; also via QYAY_LANG)
  -y, --yes          Skip interactive wizard and install all skills immediately
  --router-only      Zero-Bloat mode: install ONLY q-yay-router (remove sibling Q-Yay skills in target)
  --project <dir>    Install into <dir>/.agents/skills (single project scope)
  --with-vendor      Fetch 21 upstream repos into vendor-skills/ (shallow submodules)
  --all-agents       Force-create and install into all 13 global agent directories
  --copy             Copy folders instead of creating symlinks
  --update           Pull latest Q-Yay changes (git pull --ff-only) and sync new skills/submodules
  --uninstall        Remove only Q-Yay skills from target directories (keeps third-party skills)
  --list             List all Q-Yay skills and exit
  --show-external    Show curated external tools & MCP install guide (install-external.sh)
  -h, --help         Show this help guide

Examples:
  ./install.sh
  ./install.sh --wizard
  ./install.sh --lang en --router-only
  ./install.sh --project /path/to/my-app --router-only
  ./install.sh q-yay-router lean-engineering-workflow vibe-coding-security-guard
  ./install.sh --uninstall
EOF
  fi
}

while [ $# -gt 0 ]; do
  case "$1" in
    --lang)
      shift
      if [ $# -eq 0 ] || { [ "$1" != "en" ] && [ "$1" != "id" ]; }; then
        msg err_lang >&2
        exit 1
      fi
      LANG_CODE="$1"
      LANG_EXPLICIT=1
      ;;
    --lang=*)
      val="${1#*=}"
      if [ "$val" != "en" ] && [ "$val" != "id" ]; then
        msg err_lang >&2
        exit 1
      fi
      LANG_CODE="$val"
      LANG_EXPLICIT=1
      ;;
    --wizard|-i)
      WIZARD_MODE=1
      ;;
    -y|--yes)
      YES_MODE=1
      ;;
    --with-vendor)
      WITH_VENDOR=1
      ;;
    --copy)
      COPY_MODE=1
      ;;
    --router-only)
      ROUTER_ONLY=1
      ;;
    --all-agents)
      ALL_AGENTS=1
      ;;
    --uninstall)
      UNINSTALL=1
      ;;
    --update)
      UPDATE_MODE=1
      ;;
    --list)
      LIST_MODE=1
      ;;
    --show-external)
      SHOW_EXTERNAL=1
      ;;
    --project)
      shift
      if [ $# -eq 0 ]; then
        msg err_project >&2
        exit 1
      fi
      PROJECT_DIR="$1"
      ;;
    --project=*)
      PROJECT_DIR="${1#*=}"
      ;;
    -h|--help)
      SHOW_HELP=1
      ;;
    *)
      SELECTED+=("$1")
      ;;
  esac
  shift
done

if [ "$SHOW_HELP" -eq 1 ]; then
  show_help
  exit 0
fi

ALL_SKILLS=()
for skill_path in "$SKILLS_SRC"/*/; do
  [ -f "$skill_path/SKILL.md" ] || continue
  ALL_SKILLS+=("$(basename "$skill_path")")
done

if [ "$LIST_MODE" -eq 1 ]; then
  msg list_header "${#ALL_SKILLS[@]}"
  idx=1
  for name in "${ALL_SKILLS[@]}"; do
    printf "  %02d. %s\n" "$idx" "$name"
    idx=$((idx + 1))
  done
  exit 0
fi

if [ "$SHOW_EXTERNAL" -eq 1 ]; then
  if [ -f "$REPO_DIR/install-external.sh" ]; then
    bash "$REPO_DIR/install-external.sh"
  else
    msg ext_missing
  fi
  exit 0
fi

HAS_ACTION_FLAGS=0
if [ "$ROUTER_ONLY" -eq 1 ] || [ "$UNINSTALL" -eq 1 ] || [ "$UPDATE_MODE" -eq 1 ] || [ "$YES_MODE" -eq 1 ] || \
   [ "$WITH_VENDOR" -eq 1 ] || [ "$ALL_AGENTS" -eq 1 ] || [ "$COPY_MODE" -eq 1 ] || \
   [ -n "$PROJECT_DIR" ] || [ ${#SELECTED[@]} -gt 0 ]; then
  HAS_ACTION_FLAGS=1
fi

RUN_WIZARD=0
if [ "$WIZARD_MODE" -eq 1 ]; then
  RUN_WIZARD=1
elif [ "$HAS_ACTION_FLAGS" -eq 0 ] && [ -t 0 ]; then
  RUN_WIZARD=1
fi

show_logo() {
  # Pure-ASCII rendering of assets/q-yay-logo.png
  local W="" C="" G="" D="" R=""
  if [ -t 1 ]; then
    W=$'\033[97m'
    C=$'\033[96m'
    G=$'\033[37m'
    D=$'\033[90m'
    R=$'\033[0m'
  fi
  printf '%s              /\               %s\n' "$W" "$R"
  printf '%s         _.--/%s^^%s\--._          %s\n' "$W" "$C" "$W" "$R"
  printf '%s      .-"   /====\   "-.       %s  ___         __   __   ___   __   __%s\n' "$W" "$C" "$R"
  printf '%s    ."   _./__\/__\._   ".     %s / _ \        \ \ / /  / _ \  \ \ / /%s\n' "$W" "$C" "$R"
  printf '%s   |   /  .-o-  -o-.  \   |    %s| | | |  ---   \ V /  | |_| |  \ V / %s\n' "$W" "$C" "$R"
  printf '%s   |  |  /          \  |  |    %s| |_| |         | |   |  _  |   | |  %s\n' "$W" "$C" "$R"
  printf '%s  {   | |    %s</>%s     | |   }   %s \__\_\         |_|   |_| |_|   |_|  %s\n' "$W" "$C" "$W" "$C" "$R"
  printf '%s   |  |  \          /  |  |    %s\n' "$W" "$R"
  printf '%s   |  /\  \________/  /\  |    %s      Quality Your Agents Yield      %s\n' "$W" "$G" "$R"
  printf '%s    ". |  %so%s\ |  | /%so%s  | ."     %s  -----------------------------------%s\n' "$W" "$C" "$W" "$C" "$W" "$D" "$R"
  printf '%s      "-.___\\\\/\\//___.-"       %s\n' "$W" "$R"
  printf '%s              \/               %s\n\n' "$W" "$R"
}

clear_screen() {
  if [ -t 1 ]; then
    clear 2>/dev/null || true
  fi
}

if [ "$RUN_WIZARD" -eq 1 ]; then
  if [ "$LANG_EXPLICIT" -eq 0 ]; then
    clear_screen
    show_logo
    echo "Select language / Pilih bahasa:"
    echo "  [1] English (EN)"
    echo "  [2] Bahasa Indonesia (ID)"
    printf "Choice / Pilihan [1-2] (default 1): "
    read -r lang_choice
    case "${lang_choice:-1}" in
      2|id|ID|bahasa|indonesia) LANG_CODE="id" ;;
      *) LANG_CODE="en" ;;
    esac
  fi

  clear_screen
  show_logo
  msg banner
  msg wizard_mode_header
  msg wizard_mode_1
  msg wizard_mode_2 "${#ALL_SKILLS[@]}"
  msg wizard_mode_3
  msg wizard_mode_4
  msg wizard_mode_5
  msg wizard_choice_prompt
  read -r mode_choice
  mode_choice="${mode_choice:-1}"

  case "$mode_choice" in
    1)
      ROUTER_ONLY=1
      ;;
    2)
      ROUTER_ONLY=0
      SELECTED=()
      ;;
    3)
      echo ""
      msg list_header "${#ALL_SKILLS[@]}"
      idx=1
      for name in "${ALL_SKILLS[@]}"; do
        printf "  %02d. %s\n" "$idx" "$name"
        idx=$((idx + 1))
      done
      msg wizard_pick_prompt
      read -r raw_pick
      raw_pick="${raw_pick//,/ }"
      raw_pick="${raw_pick//;/ }"
      SELECTED=()
      for tok in $raw_pick; do
        if [[ "$tok" =~ ^[0-9]+$ ]]; then
          if [ "$tok" -ge 1 ] && [ "$tok" -le "${#ALL_SKILLS[@]}" ]; then
            SELECTED+=("${ALL_SKILLS[$((tok - 1))]}")
          fi
        else
          SELECTED+=("$tok")
        fi
      done
      if [ ${#SELECTED[@]} -eq 0 ]; then
        msg wizard_no_valid_skills >&2
        exit 1
      fi
      ;;
    4)
      UNINSTALL=1
      ;;
    5)
      UPDATE_MODE=1
      ;;
    *)
      msg wizard_invalid_choice
      ROUTER_ONLY=1
      ;;
  esac

  if [ "$UNINSTALL" -eq 0 ] && [ "$UPDATE_MODE" -eq 0 ] && [ "$WITH_VENDOR" -eq 0 ]; then
    msg wizard_vendor_prompt
    read -r vendor_choice
    case "${vendor_choice:-n}" in
      y|Y|yes|YES|ya|YA) WITH_VENDOR=1 ;;
    esac
  fi
  echo ""
fi

TARGETS=()
if [ -n "$PROJECT_DIR" ]; then
  mkdir -p "$PROJECT_DIR"
  ABS_PROJECT="$(cd "$PROJECT_DIR" && pwd)"
  TARGETS+=("$ABS_PROJECT/.agents/skills")
elif [ "$ALL_AGENTS" -eq 1 ]; then
  for entry in "${AGENT_ENTRIES[@]}"; do
    TARGETS+=("${entry#*|}")
  done
else
  for entry in "${AGENT_ENTRIES[@]}"; do
    parent="${entry%%|*}"
    target="${entry#*|}"
    if [ -d "$parent" ] || [ -d "$target" ]; then
      TARGETS+=("$target")
    fi
  done
  if [ ${#TARGETS[@]} -eq 0 ]; then
    TARGETS+=("$HOME/.agents/skills")
  fi
fi

remove_dest() {
  local dest="$1"
  if [ -L "$dest" ] || [ -f "$dest" ]; then
    rm -f "$dest"
  elif [ -d "$dest" ]; then
    rm -rf "$dest"
  fi
}

install_skill() {
  local skill_name="$1"
  local skill_path="$SKILLS_SRC/$skill_name"
  if [ ! -f "$skill_path/SKILL.md" ]; then
    msg skill_missing "$skill_name"
    return 0
  fi
  for target in "${TARGETS[@]}"; do
    mkdir -p "$target"
    local dest="$target/$skill_name"
    remove_dest "$dest"
    if [ "$COPY_MODE" -eq 1 ]; then
      cp -R "$skill_path" "$dest"
    else
      ln -s "$skill_path" "$dest"
    fi
  done
  if [ "$COPY_MODE" -eq 1 ]; then
    msg install_ok "Copied" "$skill_name" "${#TARGETS[@]}"
  else
    msg install_ok "Linked" "$skill_name" "${#TARGETS[@]}"
  fi
}

if [ "$UNINSTALL" -eq 1 ]; then
  removed=0
  for target in "${TARGETS[@]}"; do
    [ -d "$target" ] || continue
    for skill_name in "${ALL_SKILLS[@]}"; do
      dest="$target/$skill_name"
      if [ -e "$dest" ] || [ -L "$dest" ]; then
        remove_dest "$dest"
        removed=$((removed + 1))
      fi
    done
  done
  rm -f "$ROUTER_POINTER_FILE"
  msg uninstall_ok "$removed" "${#TARGETS[@]}"
  exit 0
fi

if [ "$UPDATE_MODE" -eq 1 ]; then
  if [ ! -d "$REPO_DIR/.git" ]; then
    msg update_not_git >&2
    exit 1
  fi
  msg update_pull
  git -C "$REPO_DIR" pull --ff-only
  ALL_SKILLS=()
  for skill_path in "$SKILLS_SRC"/*/; do
    [ -f "$skill_path/SKILL.md" ] || continue
    ALL_SKILLS+=("$(basename "$skill_path")")
  done

  if [ "$ROUTER_ONLY" -eq 0 ] && [ ${#SELECTED[@]} -eq 0 ] && [ ${#TARGETS[@]} -gt 0 ]; then
    probe_target="${TARGETS[0]}"
    if [ -e "$probe_target/q-yay-router" ] || [ -L "$probe_target/q-yay-router" ]; then
      sibling_count=0
      for sname in "${ALL_SKILLS[@]}"; do
        [ "$sname" = "q-yay-router" ] && continue
        if [ -e "$probe_target/$sname" ] || [ -L "$probe_target/$sname" ]; then
          sibling_count=$((sibling_count + 1))
        fi
      done
      if [ "$sibling_count" -eq 0 ]; then
        ROUTER_ONLY=1
        msg update_keep_router
      fi
    fi
  fi

  if [ "$WITH_VENDOR" -eq 0 ] && [ -d "$REPO_DIR/vendor-skills" ]; then
    for sub in "$REPO_DIR/vendor-skills"/*/; do
      [ -d "$sub" ] || continue
      if [ -n "$(ls -A "$sub" 2>/dev/null || true)" ]; then
        WITH_VENDOR=1
        msg update_keep_vendor
        break
      fi
    done
  fi
fi

msg active_targets "${#TARGETS[@]}"
for t in "${TARGETS[@]}"; do
  echo "  - $t"
done

if [ "$WITH_VENDOR" -eq 1 ]; then
  if [ -f "$REPO_DIR/.gitmodules" ]; then
    msg init_vendor
    git -C "$REPO_DIR" submodule sync --recursive >/dev/null 2>&1 || true
    if ! git -C "$REPO_DIR" -c core.longpaths=true submodule update --init --depth 1; then
      msg vendor_fallback
      if ! git -C "$REPO_DIR" -c core.longpaths=true submodule update --init --remote --depth 1 --force; then
        msg vendor_warn_continue
      fi
    fi
  else
    msg no_gitmodules
  fi
fi

printf '%s\n' "$REPO_DIR" > "$ROUTER_POINTER_FILE"

if [ "$ROUTER_ONLY" -eq 1 ]; then
  for target in "${TARGETS[@]}"; do
    [ -d "$target" ] || continue
    for skill_name in "${ALL_SKILLS[@]}"; do
      [ "$skill_name" = "q-yay-router" ] && continue
      dest="$target/$skill_name"
      if [ -e "$dest" ] || [ -L "$dest" ]; then
        remove_dest "$dest"
      fi
    done
  done
  install_skill "q-yay-router"
  msg zero_bloat_active "$REPO_DIR"
elif [ ${#SELECTED[@]} -gt 0 ]; then
  for skill_name in "${SELECTED[@]}"; do
    install_skill "$skill_name"
  done
else
  for skill_name in "${ALL_SKILLS[@]}"; do
    install_skill "$skill_name"
  done
fi

echo ""
msg done_header
msg done_hint
