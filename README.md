# homebrew-tap

Homebrew tap for [RSearch](https://github.com/St4nleyX/RSearch).

## Install

```bash
brew install St4nleyX/tap/rsearch
```

## Upgrade

```bash
brew update
brew upgrade rsearch
```

## Agent Skill

After installing via Homebrew, you can copy the bundled `SKILL.md` for `pi` or other Agent Skills-compatible tools:

```bash
mkdir -p ~/.pi/agent/skills/rsearch
cp "$(brew --prefix rsearch)/share/rsearch/SKILL.md" ~/.pi/agent/skills/rsearch/SKILL.md
```
