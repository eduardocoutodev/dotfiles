#!/bin/sh
set -eu

root=$(cd "$(dirname "$0")/../agents" && pwd -P)
if [ -f "$root/../.git" ] && [ -f "$(git -C "$root" rev-parse --absolute-git-dir)/commondir" ]; then
    echo 'Run the installer from the main checkout. Removing this worktree would break the installed links.' >&2
    exit 1
fi
skills=$HOME/.agents/skills
claude=${CLAUDE_CONFIG_DIR:-$HOME/.claude}
codex=${CODEX_HOME:-$HOME/.codex}
opencode=${XDG_CONFIG_HOME:-$HOME/.config}/opencode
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

for dir in "$root"/skills/*; do
    [ -f "$dir/SKILL.md" ] || continue
    dest=$skills/${dir##*/}
    if [ -L "$dest" ] && [ ! -e "$dest" ]; then
        case $(readlink "$dest") in
            */agents/skills/"${dir##*/}") unlink "$dest" ;;
        esac
    fi
    link "$dir" "$dest"
done

# Only link into an existing Claude profile.
[ -d "$claude" ] || exit 0
mkdir -p "$claude/skills"
link "$root/AGENTS.md" "$claude/CLAUDE.md"
for dir in "$skills"/*; do
    [ -f "$dir/SKILL.md" ] || continue
    link "$dir" "$claude/skills/${dir##*/}"
done
