#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DIR="$REPO_DIR/skills"
MAX_DESC_CHARS="${MAX_DESC_CHARS:-260}"
MAX_TOTAL_DESC_CHARS="${MAX_TOTAL_DESC_CHARS:-7000}"

python3 - "$REPO_DIR" "$SKILLS_DIR" "$MAX_DESC_CHARS" "$MAX_TOTAL_DESC_CHARS" << 'PYEOF'
import os
import re
import sys

repo_dir, skills_dir, max_desc, max_total = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
errors = []
skill_count = 0
total_desc_chars = 0

for entry in sorted(os.listdir(skills_dir)):
    folder = os.path.join(skills_dir, entry)
    if not os.path.isdir(folder):
        continue
    skill_md = os.path.join(folder, "SKILL.md")
    if not os.path.isfile(skill_md):
        errors.append(f"Missing SKILL.md in skills/{entry}")
        continue
    skill_count += 1
    with open(skill_md, "rb") as f:
        raw_bytes = f.read()
    text = raw_bytes.decode("utf-8")
    m = re.match(r"^---\nname:\s*([^\n]+)\ndescription:\s*([^\n]+)\n---", text)
    if not m:
        errors.append(f"Invalid frontmatter in skills/{entry}/SKILL.md")
        continue
    name, desc = m.group(1).strip(), m.group(2).strip()
    if name != entry:
        errors.append(f"Name mismatch in skills/{entry}/SKILL.md: name='{name}'")
    if not desc:
        errors.append(f"Empty description in skills/{entry}/SKILL.md")
    if len(desc) > max_desc:
        errors.append(f"Description too long ({len(desc)} > {max_desc}) in skills/{entry}/SKILL.md")
    total_desc_chars += len(desc)

if total_desc_chars > max_total:
    errors.append(f"Total description chars ({total_desc_chars}) exceeds budget ({max_total})")

# Validate relative links and code paths inside skills/
for root, _, files in os.walk(skills_dir):
    for fname in files:
        if not fname.endswith(".md"):
            continue
        fpath = os.path.join(root, fname)
        rel = os.path.relpath(fpath, repo_dir).replace(os.sep, "/")
        with open(fpath, "r", encoding="utf-8") as f:
            content = f.read()
        for target in re.findall(r"\[[^\]]+\]\(([^)#\s]+)\)", content):
            if re.match(r"^(https?:|mailto:|data:)", target):
                continue
            if not os.path.exists(os.path.join(root, target)):
                errors.append(f"Broken markdown link in {rel} -> {target}")
        for target in re.findall(r"`((?:\.\./[a-z0-9-]+/SKILL\.md)|(?:(?:references|templates)/[a-z0-9._-]+))`", content):
            if "*" in target:
                continue
            if not os.path.exists(os.path.join(root, target)):
                errors.append(f"Broken code path reference in {rel} -> {target}")

# Validate UTF-8 no BOM & LF endings
for root, dirs, files in os.walk(repo_dir):
    dirs[:] = [d for d in dirs if d not in (".git", "node_modules", "vendor-skills")]
    for fname in files:
        ext = os.path.splitext(fname)[1]
        if ext not in (".sh", ".ps1", ".md", ".html") and not fname.startswith(".git"):
            continue
        fpath = os.path.join(root, fname)
        rel = os.path.relpath(fpath, repo_dir).replace(os.sep, "/")
        with open(fpath, "rb") as f:
            b = f.read()
        if b.startswith(b"\xef\xbb\xbf"):
            errors.append(f"UTF-8 BOM detected in {rel}")
        if ext in (".sh", ".md", ".html") and b"\r\n" in b:
            errors.append(f"CRLF detected in LF-only file: {rel}")

# Validate router coverage for every skill folder
skill_names = sorted(d for d in os.listdir(skills_dir) if os.path.isdir(os.path.join(skills_dir, d)))
router_path = os.path.join(skills_dir, "q-yay-router", "SKILL.md")
router_text = open(router_path, "r", encoding="utf-8").read() if os.path.isfile(router_path) else ""
for sname in skill_names:
    if sname != "q-yay-router" and sname not in router_text:
        errors.append(f"Orphan skill not routed in skills/q-yay-router/SKILL.md: {sname}")

for readme in ("README.md", "README.id.md"):
    rp = os.path.join(repo_dir, readme)
    if os.path.isfile(rp):
        with open(rp, "r", encoding="utf-8") as f:
            rt = f.read()
        if not re.search(rf"\b{skill_count}\s+(?:core\s+)?skills?\b", rt, re.IGNORECASE):
            errors.append(f"Skill count ({skill_count}) not mentioned accurately in {readme}")
        for sname in skill_names:
            if sname not in rt:
                errors.append(f"Skill '{sname}' missing from {readme}")

print(f"Validated {skill_count} skills | Total description chars: {total_desc_chars} / {max_total}")
if errors:
    print(f"[FAIL] Found {len(errors)} issue(s):")
    for e in errors:
        print(f"  - {e}")
    sys.exit(1)
print("[PASS] All Q-Yay checks passed!")
PYEOF
