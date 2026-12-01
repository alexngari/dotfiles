# dotfiles

My shell aliases and coding-agent customizations for macOS.

## Install

```sh
git clone <this repo> ~/src/personal/dotfiles
cd ~/src/personal/dotfiles
./install.sh
```

`install.sh` can be re-run at any time. It:

1. Symlinks each folder in `skills/` into `~/.claude/skills` and `~/.agents/skills`. Set `SKILL_TARGETS` to change the destinations, e.g. `SKILL_TARGETS="$HOME/.claude/skills" ./install.sh`. An existing non-symlink at a destination is moved to `<name>.backup.<timestamp>`.
2. Adds a marked block to `~/.zshrc` that exports `DOTFILES_DIR` and sources `aliases/aliases.zsh`.

Since skills are symlinked, edits in this repo take effect immediately. Re-run the script after adding a new skill.

## Layout

```
aliases/aliases.zsh   shell aliases
skills/<name>/        agent skills (SKILL.md plus any supporting files)
install.sh            installer
```

## Skills

| Skill | What it does | Source |
| --- | --- | --- |
| `grill-me` | Entry point: starts a relentless interview to sharpen a plan. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/fe3b143d813e0d9f0b22531e4e4c5f239745d643/skills/productivity/grill-me) |
| `grilling` | The interview itself; `grill-me` hands off to it, so both are needed. | [mattpocock/skills](https://github.com/mattpocock/skills/tree/fe3b143d813e0d9f0b22531e4e4c5f239745d643/skills/productivity/grilling) |
| `unslop` | Cuts AI tells from writing. | [cursor/plugins `pstack`](https://github.com/cursor/plugins/tree/43fc4fd50d73f4f32cca95cf8563a4c7b24b80c9/pstack/skills/unslop) by Lauren Tan |

The third-party skills are copied unchanged from the linked commits. Each one keeps its upstream MIT `LICENSE` file. See [skills/SOURCES.md](skills/SOURCES.md) for full sources and how to update them.
