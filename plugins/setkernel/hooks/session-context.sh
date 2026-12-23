#!/bin/sh
# SessionStart: print the git state an agent would otherwise gather with several commands, the org
# rules index and the org version holds. Claude Code adds a SessionStart hook's stdout to the session
# context. Local git only, no network, POSIX sh (the agent VMs have no Node). Fails open: always exits 0.
# Outside a git work tree (a fleet run folder) it still prints the index, the org-rules line and the holds.
# The whole output stays under Claude Code's 10,000-character hook cap (tests/run.sh checks it).
policy="$(cd "$(dirname "$0")/.." 2>/dev/null && pwd)/policy"
holds=$policy/holds.md
echo "# Session context (setkernel plugin)"

if cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null && git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  branch=$(git branch --show-current 2>/dev/null)
  head=$(git log -1 --format='%h %s (%cr)' 2>/dev/null)
  echo "- Branch \`${branch:-(detached)}\` at ${head:-(no commits)}"

  # --no-optional-locks keeps this from taking the index lock another agent's git command may need.
  changed=$(git --no-optional-locks status --short 2>/dev/null)
  if [ -n "$changed" ]; then
    n=$(printf '%s\n' "$changed" | wc -l | tr -d ' ')
    echo "- Working tree: $n changed path(s); treat changes you did not make as someone else's work:"
    printf '%s\n' "$changed" | head -n 15 | sed 's/^/  - /'
    [ "$n" -gt 15 ] && echo "  - … $((n - 15)) more (git status --short)"
  else
    echo "- Working tree: clean"
  fi
fi
# The org rules index (generated from rules/index.md); the core rules come from managed settings.
if [ -r "$policy/index.md" ]; then
  echo
  cat "$policy/index.md"
  echo
fi
echo "- Follow the setkernel org rules and this repo's AGENTS.md; end with Blocked on owner / Changed / Found."

# The org version holds (generated from policy/versions.json; the plugin auto-updates from main).
if [ -r "$holds" ]; then
  echo
  cat "$holds"
fi
exit 0
