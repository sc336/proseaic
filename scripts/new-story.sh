#!/usr/bin/env bash
# Create a new story repository wired to the Proseaic writing system.
#
# Usage:
#   scripts/new-story.sh [options] <target-dir> <story-title>
#
# Options:
#   --system-ref REF      Remote branch, tag, or commit to check out in
#                         `system/` (default: the remote's default branch).
#   --system-remote URL   Git remote/URL of the Proseaic writing system
#                         (default: this checkout's "origin", else its path).
#   -h, --help            Show this help.
#
# The target directory must not exist or must be an empty git repository.
# The script initializes git (branch main), adds the system repo as the
# `system` submodule at the chosen ref, copies the `story/` templates,
# creates the expected symlinks, and writes `opencode.json` and `AGENTS.md`.
# It does not commit or push; review and commit the result yourself.

set -euo pipefail

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
SYSTEM_ROOT=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd -P)

usage() {
  cat <<'EOF'
Usage:
  scripts/new-story.sh [options] <target-dir> <story-title>

Options:
  --system-ref REF      Remote branch, tag, or commit to check out in
                        `system/` (default: the remote's default branch).
  --system-remote URL   Git remote/URL of the Proseaic writing system
                        (default: this checkout's "origin", else its path).
  -h, --help            Show this help.

The target directory must not exist or must be an empty git repository.
The script initializes git (branch main), adds the system repo as the
`system` submodule at the chosen ref, copies the `story/` templates,
creates the expected symlinks, and writes `opencode.json` and `AGENTS.md`.
It does not commit or push; review and commit the result yourself.
EOF
}

die() {
  printf 'new-story: %s\n' "$*" >&2
  exit 1
}

SYSTEM_REMOTE=""
SYSTEM_REF=""
TARGET=""
while [ $# -gt 0 ]; do
  case "$1" in
    --system-ref)
      [ $# -ge 2 ] || die "--system-ref needs a branch, tag, or commit"
      SYSTEM_REF=$2
      shift 2
      ;;
    --system-ref=*)
      SYSTEM_REF=${1#*=}
      shift
      ;;
    --system-remote)
      [ $# -ge 2 ] || die "--system-remote needs a URL"
      SYSTEM_REMOTE=$2
      shift 2
      ;;
    --system-remote=*)
      SYSTEM_REMOTE=${1#*=}
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    --)
      shift
      break
      ;;
    -*)
      die "unknown option: $1 (try --help)"
      ;;
    *)
      break
      ;;
  esac
done

[ $# -ge 2 ] || die "usage: new-story.sh [options] <target-dir> <story-title>"
TARGET=$1
shift
STORY_TITLE="$*"

if [ -z "$SYSTEM_REMOTE" ]; then
  if git -C "$SYSTEM_ROOT" remote get-url origin >/dev/null 2>&1; then
    SYSTEM_REMOTE=$(git -C "$SYSTEM_ROOT" remote get-url origin)
  else
    SYSTEM_REMOTE=$SYSTEM_ROOT
    printf 'new-story: no origin remote in %s; using local path %s for system\n' \
      "$SYSTEM_ROOT" "$SYSTEM_REMOTE" >&2
  fi
elif [ -d "$SYSTEM_REMOTE" ]; then
  SYSTEM_REMOTE=$(CDPATH= cd -- "$SYSTEM_REMOTE" && pwd -P)
fi

# --- Prepare the target repository -----------------------------------------
if [ -e "$TARGET" ]; then
  [ -d "$TARGET" ] || die "target exists and is not a directory: $TARGET"
  if [ -n "$(find "$TARGET" -mindepth 1 -maxdepth 1 ! -name .git -print -quit)" ]; then
    die "target directory is not empty: $TARGET"
  fi
fi
mkdir -p "$TARGET"
if [ ! -d "$TARGET/.git" ]; then
  git -C "$TARGET" init -q -b main 2>/dev/null \
    || { git -C "$TARGET" init -q; git -C "$TARGET" symbolic-ref HEAD refs/heads/main; }
fi
TARGET=$(CDPATH= cd -- "$TARGET" && pwd -P)

# --- Attach the writing system as `system/` --------------------------------
[ ! -e "$TARGET/system" ] || die "$TARGET/system already exists"
submodule_git=(git)
if [ -d "$SYSTEM_REMOTE" ]; then
  submodule_git=(git -c protocol.file.allow=always)
fi
"${submodule_git[@]}" -C "$TARGET" submodule add -q "$SYSTEM_REMOTE" system
if [ -n "$SYSTEM_REF" ]; then
  ref_sha=$(git -C "$TARGET/system" rev-parse --verify --quiet \
      "refs/remotes/origin/${SYSTEM_REF}^{commit}" \
    || git -C "$TARGET/system" rev-parse --verify --quiet "${SYSTEM_REF}^{commit}" \
    || true)
  [ -n "$ref_sha" ] || die "cannot resolve system ref '$SYSTEM_REF' in $SYSTEM_REMOTE"
  git -C "$TARGET/system" checkout -q --detach "$ref_sha"
  git -C "$TARGET" add system
fi

SYSTEM="$TARGET/system"

# Fail early with an actionable message if the chosen ref is incomplete.
missing=""
for path in process/workflow.md story/pitch.md story/bible/concerns \
  story/agent-notes story/manager .opencode/roles .opencode/agents \
  .opencode/commands .opencode/commands/chat-advocate.md \
  .opencode/commands/chat-manager.md; do
  [ -e "$SYSTEM/$path" ] || missing="$missing $path"
done
sub_sha=$(git -C "$SYSTEM" rev-parse --short HEAD 2>/dev/null || printf 'unknown')
if [ -n "$missing" ]; then
  printf 'new-story: system commit %s (ref %s) is missing:%s\n' \
    "$sub_sha" "${SYSTEM_REF:-default branch}" "$missing" >&2
  printf '  system remote: %s\n' "$SYSTEM_REMOTE" >&2
  printf 'Choose a ref/remote that includes these files with --system-ref or\n' >&2
  printf -- '--system-remote, then remove %s and rerun the script.\n' "$TARGET" >&2
  exit 1
fi

# --- Copy story templates ---------------------------------------------------
if [ -e "$TARGET/story" ]; then
  printf 'new-story: keeping existing story directory\n'
else
  cp -R "$SYSTEM/story" "$TARGET/story"
fi

# --- Symlink workflow/system paths -----------------------------------------
link_path() {
  local link_name=$1 link_target=$2
  if [ -L "$TARGET/$link_name" ]; then
    ln -sfn "$link_target" "$TARGET/$link_name"
  elif [ -e "$TARGET/$link_name" ]; then
    printf 'new-story: keeping existing %s (expected symlink to %s)\n' \
      "$link_name" "$link_target"
  else
    ln -s "$link_target" "$TARGET/$link_name"
  fi
}

link_path process system/process
link_path skills system/skills
link_path references system/references

mkdir -p "$TARGET/.opencode"
for dir in roles agents commands; do
  link_path ".opencode/$dir" "../system/.opencode/$dir"
done

# --- Write opencode.json ----------------------------------------------------
if [ -e "$TARGET/opencode.json" ]; then
  printf 'new-story: keeping existing opencode.json\n'
else
  cat > "$TARGET/opencode.json" <<'EOF'
{
  "$schema": "https://opencode.ai/config.json",
  "skills": ["./system/skills"],
  "references": {
    "system": {
      "path": "./system",
      "description": "Writing workflow, roles, and craft references"
    }
  }
}
EOF
fi

# --- Write AGENTS.md --------------------------------------------------------
if [ -e "$TARGET/AGENTS.md" ]; then
  printf 'new-story: keeping existing AGENTS.md\n'
else
  cat > "$TARGET/AGENTS.md" <<'EOF'
# __STORY_TITLE__

This is a story repository. Before any story work, read
`process/workflow.md` — it is the operating manual for the team, and it
defines budgets, approvals, and escalation.

- Story canon lives under `story/` (pitch, bible, chapters). Follow the
  workflow's change-control rules. Writing decisions are one immutable ADR
  per file under `story/bible/decisions/`; never edit, delete, reorder, or
  renumber an existing ADR — corrections and supersessions are new files
  citing the old ID. Process/tooling decisions live in the files they
  govern.
- Author-owned concerns live under `story/bible/concerns/` (one concern
  advocate per active concern). Per-agent notes under `story/agent-notes/`
  are private, non-binding memory; workflow manager reports under
  `story/manager/` are observations, not canon or ADRs.
- The team's shared role instructions live in `.opencode/roles/`; paired
  pipeline and interactive definitions live in `.opencode/agents/`. To run
  the pipeline, use `/swarm` or select **orchestrator-pipeline**. To talk
  directly to a role, start a new session and use its `/chat-…` command
  (including `/chat-advocate` for a concern advocate and `/chat-manager`
  for the workflow manager). Authority settles choices; the text settles
  facts — see the workflow.
- `skills/` and `references/` are craft reference material; the team
  consumes them read-only.
- The author guide for declaring concerns and reading advocate/workflow
  manager output is `system/docs/working-with-advocates.md`.
EOF
  TITLE="$STORY_TITLE" perl -0pi -e 's/\Q__STORY_TITLE__\E/$ENV{TITLE}/g' \
    "$TARGET/AGENTS.md"
fi

# --- Validate ---------------------------------------------------------------
fail=0
check() {
  if [ ! -e "$1" ]; then
    printf 'new-story: missing %s\n' "$1" >&2
    fail=1
  fi
}
check "$TARGET/process/workflow.md"
check "$TARGET/skills"
check "$TARGET/references"
check "$TARGET/story/pitch.md"
check "$TARGET/story/bible/setting.md"
check "$TARGET/story/bible/plot.md"
check "$TARGET/story/bible/style.md"
check "$TARGET/story/bible/characters/README.md"
check "$TARGET/story/bible/concerns/README.md"
check "$TARGET/story/bible/decisions/README.md"
check "$TARGET/story/chapters/README.md"
check "$TARGET/story/agent-notes/README.md"
check "$TARGET/story/manager/README.md"
check "$TARGET/.opencode/roles/advocate-concern.md"
check "$TARGET/.opencode/roles/workflow-manager.md"
check "$TARGET/.opencode/roles"
check "$TARGET/.opencode/agents"
check "$TARGET/.opencode/agents/advocate-concern-pipeline.md"
check "$TARGET/.opencode/agents/advocate-concern-interactive.md"
check "$TARGET/.opencode/agents/workflow-manager-pipeline.md"
check "$TARGET/.opencode/agents/workflow-manager-interactive.md"
check "$TARGET/.opencode/commands"
check "$TARGET/.opencode/commands/chat-advocate.md"
check "$TARGET/.opencode/commands/chat-manager.md"
check "$TARGET/opencode.json"
check "$TARGET/AGENTS.md"

if command -v python3 >/dev/null 2>&1; then
  if ! python3 -c 'import json,sys; json.load(open(sys.argv[1]))' \
    "$TARGET/opencode.json"; then
    printf 'new-story: opencode.json is not valid JSON\n' >&2
    fail=1
  fi
fi
[ "$fail" -eq 0 ] || die "validation failed"

printf '\nStory repository ready at %s\n' "$TARGET"
printf 'Title (in AGENTS.md): %s\n' "$STORY_TITLE"
printf 'System: %s (%s), remote %s\n' \
  "${SYSTEM_REF:-default branch}" "$sub_sha" "$SYSTEM_REMOTE"
printf '\nNext steps:\n'
printf '  1. Review the generated files and the story templates.\n'
printf '  2. Commit and publish:\n'
printf '       git -C %s add .\n' "$(printf '%q' "$TARGET")"
printf '       git -C %s commit -m "Start story repository"\n' "$(printf '%q' "$TARGET")"
printf '       git -C %s push -u origin main\n' "$(printf '%q' "$TARGET")"
printf '  3. Open %s in OpenCode, write the pitch (or run /chat-director),\n' "$TARGET"
printf '     then run /swarm for Phase 1 (bible development).\n'
