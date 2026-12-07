#!/usr/bin/env bash
# One-line installer for the handoff-pro skill.
#
#   curl -fsSL https://raw.githubusercontent.com/tobidcoder/handoff-pro/main/install.sh | bash
#
# It copies skills/handoff-pro into the skills folder of every AI coding tool it finds on this
# computer: Claude Code, Codex, Cursor, OpenCode, Antigravity, Gemini CLI, GitHub Copilot and
# Windsurf. Nothing else is touched. Run it again any time to update.
#
# Options (pass after `bash -s --`):
#   --project   install into the current project (.claude/skills and .agents/skills) instead
#   --dry-run   show where it would install, change nothing
set -euo pipefail

NAME="handoff-pro"
REPO="tobidcoder/${NAME}"
BRANCH="main"
MODE="global"
DRY=0

for arg in "$@"; do
  case "$arg" in
    --project) MODE="project" ;;
    --dry-run) DRY=1 ;;
    -h|--help) sed -n '2,13p' "$0" 2>/dev/null || true; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; exit 1 ;;
  esac
done

say() { printf '%s\n' "$*"; }

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

say "Downloading ${NAME}..."
curl -fsSL "https://codeload.github.com/${REPO}/tar.gz/refs/heads/${BRANCH}" | tar -xz -C "$tmp"
src="$(find "$tmp" -type d -path "*/skills/${NAME}" | head -n 1)"
if [ -z "$src" ] || [ ! -f "$src/SKILL.md" ]; then
  say "Could not find skills/${NAME}/SKILL.md in the download." >&2
  exit 1
fi

targets=()
if [ "$MODE" = "project" ]; then
  targets+=(".claude/skills" ".agents/skills")
else
  # Each entry: "tool folder that proves the tool is installed|skills folder to write to"
  candidates=(
    "$HOME/.claude|$HOME/.claude/skills"                       # Claude Code
    "$HOME/.codex|$HOME/.codex/skills"                         # Codex
    "$HOME/.cursor|$HOME/.cursor/skills"                       # Cursor
    "$HOME/.config/opencode|$HOME/.config/opencode/skills"     # OpenCode
    "$HOME/.gemini/antigravity|$HOME/.gemini/config/skills"    # Antigravity
    "$HOME/.gemini|$HOME/.gemini/skills"                       # Gemini CLI
    "$HOME/.copilot|$HOME/.copilot/skills"                     # GitHub Copilot
    "$HOME/.codeium/windsurf|$HOME/.codeium/windsurf/skills"   # Windsurf
  )
  for c in "${candidates[@]}"; do
    marker="${c%%|*}"; dest="${c##*|}"
    [ -d "$marker" ] && targets+=("$dest")
  done
  # The shared folder that Codex, OpenCode, Cursor and others also read.
  targets+=("$HOME/.agents/skills")
  # No tool found at all: still install for Claude Code so the skill is ready when it is.
  [ "${#targets[@]}" -eq 1 ] && targets+=("$HOME/.claude/skills")
fi

for dest in "${targets[@]}"; do
  if [ "$DRY" -eq 1 ]; then
    say "  would install to ${dest}/${NAME}"
    continue
  fi
  mkdir -p "$dest"
  rm -rf "${dest:?}/${NAME}"
  cp -R "$src" "${dest}/${NAME}"
  say "  installed to ${dest}/${NAME}"
done

say ""
say "Done. Restart your AI tool, then try: ${NAME//-/ }"
say "Free and open source: https://github.com/${REPO}  (a star helps others find it)"
