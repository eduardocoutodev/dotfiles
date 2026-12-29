#!/bin/sh
set -eu

root=$(cd "$(dirname "$0")/../agents" && pwd -P)
skills=$HOME/.agents/skills
claude=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
codex=${CODEX_HOME:-$HOME/.codex}
opencode=${XDG_CONFIG_HOME:-$HOME/.config}/opencode
pi=${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}
mkdir -p "$skills" "$codex" "$opencode"

link() {
    if [ "$1" -ef "$2" ]; then return; fi
    if [ -e "$2" ] || [ -L "$2" ]; then
        echo "Conflict: $2 already exists. Keeping it unchanged." >&2
        exit 1
    fi
    ln -s "$1" "$2"
}

link "$root/AGENTS.md" "$codex/AGENTS.md"
link "$root/AGENTS.md" "$opencode/AGENTS.md"

walkthrough=$root/commands/walkthrough.md
mkdir -p "$opencode/commands"
link "$walkthrough" "$opencode/commands/walkthrough.md"
if [ -d "$pi" ]; then
    mkdir -p "$pi/prompts"
    link "$walkthrough" "$pi/prompts/walkthrough.md"
fi

for dir in "$root"/skills/*; do
    [ -f "$dir/SKILL.md" ] || continue
    link "$dir" "$skills/${dir##*/}"
done

# Only link into an existing Claude profile.
[ -d "$claude" ] || exit 0
mkdir -p "$claude/skills" "$claude/commands"
link "$walkthrough" "$claude/commands/walkthrough.md"
link "$root/AGENTS.md" "$claude/CLAUDE.md"
for dir in "$skills"/*; do
    [ -f "$dir/SKILL.md" ] || continue
    link "$dir" "$claude/skills/${dir##*/}"
done
