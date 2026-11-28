# setups

Target: macOS (Homebrew).

## Quick start
```bash
git clone https://github.com/kevincong/setups && cd setups && ./bootstrap.sh
```
`Brewfile` is the source of truth for installed software. Keep it fresh with:
```bash
brew bundle dump --force --file=Brewfile
```

Everything to reinstall on a fresh machine: apps, CLI/dev tools, language runtimes, and config.

## Software (see `Brewfile`)
- Apps: Chrome, Spotify, Sublime Text, IntelliJ IDEA CE, PyCharm, VS Code, Claude, Zoom, WhatsApp, Ollama
- CLI: gh, gitleaks, python 3.14, node, aws-sam-cli, elan
- npm globals (`npm-globals.txt`): claude-code, openclaw
- Manual downloads (not in Homebrew): Omnissa Horizon Client, Trader Workstation (IBKR), Kindle (App Store)
- Built in: Safari, git (via Xcode Command Line Tools)

## Config to restore
- Shell: `dotfiles/` holds `.zshrc`, `.zprofile`, `.zshenv` (template only; set `SEC_USER_AGENT` yourself) and `.npmrc`. `link-dotfiles.sh` symlinks them (run by bootstrap).
- `~/.config/git/` (git config and global ignore; there is no `~/.gitconfig`), `~/.config/gh/config.yml`
- `~/.claude/` settings, VS Code extensions (list with `ls ~/.vscode/extensions`)
- Never commit: `~/.ssh`, `~/.claude.json`, `~/.npmrc` tokens, `~/.config/gh/hosts.yml`, `~/.config/Questrade`, `~/.aws-sam`

## Manual steps after install
- [ ] `gh auth login`
- [ ] Sign in to Chrome, Spotify, JetBrains (licenses)
- [ ] Restore SSH keys, set git identity
