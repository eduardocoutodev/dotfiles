# My Dotfiles

Welcome to my dotfiles repository! This README will guide you through the setup process, ensuring you have all the necessary tools installed and configured.

## Requirements

### 1. Install Git

Make sure you have Git installed on your machine. If not, you can install it via Homebrew:

```sh
brew install git
```

### 2. Install JetBrains Mono Nerd Font

### 3. Install fzf

fzf is a command-line fuzzy finder. Install it using Homebrew:

```sh
brew install fzf
```

### 4. Install zoxide

zoxide is a smarter cd command for your terminal. Install it using Homebrew:

```sh
brew install zoxide
```

### 5. Install GNU Stow

GNU Stow is a symlink farm manager, perfect for managing your dotfiles. Install it using Homebrew:

```sh
brew install stow
```

### 6. Install BatCat

```sh
brew install bat

```

### 7. Install delta (Nice tool for git diff) [Check this example](https://twitter.com/rauchg/status/1831101354468897132)

```sh
brew install delta
```

### 08. Install Borders

```sh
brew tap FelixKratz/formulae
brew install borders
```

### 09. Start Borders

```sh
brew services start bordersƒ
```

### 10. Install Sketchy Bar

```sh
brew tap FelixKratz/formulae
brew install sketchybar
brew install --cask font-hack-nerd-font
brew install font-sf-pro
brew install --cask sf-symbols
```

### 12. Install aerospace

```sh
brew install --cask nikitabobko/tap/aerospace
```

### 13. Start Sketchybar (disabled for now)

<!-- Re-enable when SketchyBar is wanted:
```sh
brew services start sketchybar
```
-->

### 12. Install neo vim

```sh
brew install neovim
```

## Setup

Install individual packages from the repository root. For example, to set up Zsh:

```sh
cd ~/Dotfiles
stow zsh
```

### Shared agent instructions, skills and commands

Run `sh scripts/install-agents.sh` on each machine and after adding skills.
It creates missing links, leaves matching links alone and stops on conflicts.
If a previous install has a real file or directory at a destination, compare it
with the shared version and move it aside before rerunning.

- Edit `agents/AGENTS.md` for global instructions. The installer links it to
  `~/.codex/AGENTS.md` and `~/.config/opencode/AGENTS.md`.
- Put portable skills in `agents/skills/<name>/SKILL.md` with `name` and
  `description` in the front matter. See [the workflow guide](agents/skills/README.md).
- Codex and OpenCode discover `~/.agents/skills/`. The installer links each
  portable skill there.
  Keep machine-specific skills directly in `~/.agents/skills/` outside Git.
- If `~/.claude/` already exists, the installer also links the shared instructions
  and skills into it. Claude settings and history stay outside the repository.
- Edit [walkthrough.md](agents/commands/walkthrough.md) to change `/walkthrough`
  for OpenCode and existing Pi and Claude Code profiles. Run `/walkthrough`
  or `/walkthrough origin/main` to review the whole branch and local edits.
  Install the [Plannotator CLI](https://plannotator.ai/) separately and, for Pi,
  run `pi install npm:@plannotator/pi-extension`. Rerun the installer if you
  create a profile later.
