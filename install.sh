#!/bin/sh
# Install skill-forge into the skills directory of your AI agent host.
# Usage: ./install.sh [--harness auto|opencode|claude|codex|gemini|hermes|agents]
#                      [--scope global|project] [--source DIR]
#                      [--dry-run] [--uninstall] [--no-backup]
# With no arguments it auto-detects installed hosts and installs globally.
set -eu

SKILL_NAME="skill-forge"
HARNESS="auto"
SCOPE="global"
DRY_RUN=0
UNINSTALL=0
NO_BACKUP=0
SOURCE=""

usage() {
  cat <<'EOF'
Install skill-forge, a research-first builder for tested agent skills.

Usage: ./install.sh [options]

  --harness NAME  opencode | claude | codex | gemini | hermes | agents | auto (default)
  --scope SCOPE   global (default, all your projects) | project (current directory only)
  --source DIR    Folder containing SKILL.md (default: this script's folder)
  --dry-run       Show what would happen, change nothing
  --uninstall     Remove skill-forge from the install location(s)
  --no-backup     When replacing an existing copy, delete it instead of backing it up
  -h, --help      Show this help

Examples:
  ./install.sh                                # detect your hosts, install for your user
  ./install.sh --harness claude               # only Claude Code, global
  ./install.sh --scope project                # shared .agents/skills in this project
  ./install.sh --harness opencode --dry-run   # preview only
  ./install.sh --uninstall                    # remove it again
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    -h|--help) usage; exit 0 ;;
    --harness) [ $# -ge 2 ] || { echo "error: --harness needs a value" >&2; exit 2; }; HARNESS="$2"; shift 2 ;;
    --harness=*) HARNESS="${1#--harness=}"; shift ;;
    --scope) [ $# -ge 2 ] || { echo "error: --scope needs a value" >&2; exit 2; }; SCOPE="$2"; shift 2 ;;
    --scope=*) SCOPE="${1#--scope=}"; shift ;;
    --source) [ $# -ge 2 ] || { echo "error: --source needs a value" >&2; exit 2; }; SOURCE="$2"; shift 2 ;;
    --source=*) SOURCE="${1#--source=}"; shift ;;
    --dry-run) DRY_RUN=1; shift ;;
    --uninstall) UNINSTALL=1; shift ;;
    --no-backup) NO_BACKUP=1; shift ;;
    *) echo "error: unknown argument: $1 (try --help)" >&2; exit 2 ;;
  esac
done

case "$HARNESS" in
  auto|opencode|claude|codex|gemini|hermes|agents) ;;
  *) echo "error: unknown harness '$HARNESS' (try --help)" >&2; exit 2 ;;
esac
case "$SCOPE" in
  global|project) ;;
  *) echo "error: --scope must be 'global' or 'project'" >&2; exit 2 ;;
esac
if [ "$UNINSTALL" -eq 0 ] && [ -z "$SOURCE" ]; then
  SOURCE=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
fi

# --- where each harness looks for skills (verify in docs/install.md) ---
skills_dir_for() {
  # $1 = harness, uses $SCOPE; prints the skills directory
  if [ "$SCOPE" = "global" ]; then
    case "$1" in
      opencode) printf '%s\n' "${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills" ;;
      claude)   printf '%s\n' "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills" ;;
      codex)    printf '%s\n' "$HOME/.agents/skills" ;;
      gemini)   printf '%s\n' "$HOME/.gemini/skills" ;;
      hermes)   printf '%s\n' "$HOME/.hermes/skills" ;;
      agents)   printf '%s\n' "$HOME/.agents/skills" ;;
    esac
  else
    case "$1" in
      opencode) printf '%s\n' "$PWD/.opencode/skills" ;;
      claude)   printf '%s\n' "$PWD/.claude/skills" ;;
      codex)    printf '%s\n' "$PWD/.agents/skills" ;;
      gemini)   printf '%s\n' "$PWD/.gemini/skills" ;;
      agents)   printf '%s\n' "$PWD/.agents/skills" ;;
      hermes)   return 1 ;;
    esac
  fi
}

# --- collect target directories (deduped, one per line) ---
TARGETS=""
add_target() {
  case "
$TARGETS" in
    *"
$1"*) ;;
    *) TARGETS="${TARGETS}$1
" ;;
  esac
}

if [ "$HARNESS" != "auto" ]; then
  dir=$(skills_dir_for "$HARNESS") || {
    echo "error: Hermes has no project scope; use --scope global for Hermes." >&2
    exit 2
  }
  add_target "$dir"
elif [ "$SCOPE" = "project" ]; then
  # One shared folder that OpenCode, Codex and Gemini CLI all read.
  add_target "$PWD/.agents/skills"
else
  found=0
  [ -d "${XDG_CONFIG_HOME:-$HOME/.config}/opencode" ] && { add_target "$(skills_dir_for opencode)"; found=1; }
  [ -d "${CLAUDE_CONFIG_DIR:-$HOME/.claude}" ]         && { add_target "$(skills_dir_for claude)"; found=1; }
  [ -d "$HOME/.codex" ]          && { add_target "$(skills_dir_for codex)"; found=1; }
  [ -d "$HOME/.gemini" ]         && { add_target "$(skills_dir_for gemini)"; found=1; }
  [ -d "$HOME/.hermes" ]         && { add_target "$(skills_dir_for hermes)"; found=1; }
  if [ "$found" -eq 0 ]; then
    echo "No known agent host detected; installing to the shared ~/.agents/skills folder."
    echo "If your host lives elsewhere, pass --harness or copy manually (see docs/install.md)."
    add_target "$(skills_dir_for agents)"
  fi
fi

# --- validate the source before touching anything ---
if [ "$UNINSTALL" -eq 0 ]; then
  [ -f "$SOURCE/SKILL.md" ] || { echo "error: no SKILL.md in $SOURCE (pass --source DIR, or run from a skill-forge clone)" >&2; exit 1; }
  grep -q "^name:[[:space:]]*$SKILL_NAME[[:space:]]*$" "$SOURCE/SKILL.md" \
    || { echo "error: $SOURCE/SKILL.md does not declare 'name: $SKILL_NAME'" >&2; exit 1; }
  for payload in "SKILL.md" "LICENSE" "templates/research-workbook.md" "templates/topic-skill.md" "references/evaluation.md" "references/founder-example.md"; do
    [ -s "$SOURCE/$payload" ] \
      || { echo "error: $SOURCE is missing payload file $payload (or it is empty)" >&2; exit 1; }
  done
  # Prefer metadata.version (indented); fall back to top-level version: for
  # old source copies. Surrounding quotes are stripped either way.
  VERSION=$(sed -n 's/^[[:space:]][[:space:]]*version:[[:space:]]*//p' "$SOURCE/SKILL.md" | head -n 1 | tr -d "\"'")
  [ -n "$VERSION" ] || VERSION=$(sed -n 's/^version:[[:space:]]*//p' "$SOURCE/SKILL.md" | head -n 1 | tr -d "\"'")
else
  VERSION="(uninstall)"
fi

same_payload() {
  cmp -s "$SOURCE/SKILL.md" "$1/$SKILL_NAME/SKILL.md" 2>/dev/null \
    && cmp -s "$SOURCE/LICENSE" "$1/$SKILL_NAME/LICENSE" 2>/dev/null \
    && diff -rq "$SOURCE/templates" "$1/$SKILL_NAME/templates" >/dev/null 2>&1 \
    && diff -rq "$SOURCE/references" "$1/$SKILL_NAME/references" >/dev/null 2>&1
}

act_one() {
  dest="$1/$SKILL_NAME"

  if [ "$UNINSTALL" -eq 1 ]; then
    if [ ! -e "$dest" ]; then
      echo "• $dest — not installed, nothing to do"
      return 0
    fi
    if ! grep -q "^name:[[:space:]]*$SKILL_NAME[[:space:]]*$" "$dest/SKILL.md" 2>/dev/null; then
      echo "• $dest — SKILL.md does not belong to skill-forge; refusing to remove it" >&2
      return 1
    fi
    if [ "$DRY_RUN" -eq 1 ]; then
      echo "• would remove $dest"
    else
      rm -rf "$dest"
      echo "• removed $dest"
    fi
    return 0
  fi

  if [ -e "$dest" ] && same_payload "$1"; then
    echo "• $dest — already up to date (version ${VERSION:-unknown})"
    return 0
  fi

  backup=""
  if [ -e "$dest" ]; then
    backup="$dest.bak.$(date +%Y%m%d%H%M%S).$$"
  fi

  if [ "$DRY_RUN" -eq 1 ]; then
    if [ -n "$backup" ]; then
      echo "• would back up $dest → $backup, then install version ${VERSION:-unknown} there"
    else
      echo "• would install version ${VERSION:-unknown} → $dest"
    fi
    return 0
  fi

  mkdir -p "$1"
  if [ -e "$dest" ]; then
    if [ "$NO_BACKUP" -eq 1 ]; then
      rm -rf "$dest"
      echo "• replaced $dest (--no-backup)"
    else
      mv "$dest" "$backup"
      echo "• backed up previous copy → $backup"
    fi
  fi
  mkdir -p "$dest"
  cp "$SOURCE/SKILL.md" "$dest/SKILL.md"
  cp "$SOURCE/LICENSE" "$dest/LICENSE"
  cp -R "$SOURCE/templates" "$dest/templates"
  cp -R "$SOURCE/references" "$dest/references"

  # Verify what landed; on failure roll back so no partial copy remains.
  if ! { grep -q "^name:[[:space:]]*$SKILL_NAME[[:space:]]*$" "$dest/SKILL.md" \
    && [ -s "$dest/LICENSE" ] \
    && [ -f "$dest/templates/research-workbook.md" ] \
    && [ -f "$dest/templates/topic-skill.md" ] \
    && [ -f "$dest/references/evaluation.md" ] \
    && [ -f "$dest/references/founder-example.md" ]; }; then
    if [ -n "$backup" ] && [ -e "$backup" ]; then
      rm -rf "$dest"
      mv "$backup" "$dest"
      echo "• restored previous copy → $dest" >&2
    else
      rm -rf "$dest"
      echo "• removed partial copy → $dest" >&2
    fi
    echo "error: verification failed for $dest" >&2
    return 1
  fi
  echo "• installed version ${VERSION:-unknown} → $dest"
}

targets_file=$(mktemp)
printf '%s' "$TARGETS" > "$targets_file"
while IFS= read -r dir; do
  [ -n "$dir" ] && act_one "$dir"
done < "$targets_file"
rm -f "$targets_file"

if [ "$UNINSTALL" -eq 1 ]; then
  echo "Done. skill-forge removed from the location(s) above (backups, if any, were left untouched)."
else
  echo
  echo "Done. Your host may need a restart or a new session before it sees the new skill."
  echo "Try it:  \"Build me a skill for [subject], from [whose work / which sources].\""
fi
