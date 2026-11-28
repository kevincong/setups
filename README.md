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
- Apps: Chrome, Spotify, Sublime Text, IntelliJ IDEA CE, PyCharm, VS Code, Claude, Zoom, Webex, WhatsApp, Ollama
- CLI: gh, gitleaks, python 3.13/3.14
- Apple apps from App Store: GarageBand, iMovie, Keynote, Numbers, Pages, Kindle
- Manual downloads (not in Homebrew): Omnissa Horizon Client, Questrade IQ Edge, Trader Workstation (IBKR)
- Built in: Safari, git (via Xcode Command Line Tools)

## Config to restore
- `~/.gitconfig`, `~/.vimrc`, shell rc, `~/.m2/settings.xml`, `~/.kube/config`
- SSH/GPG keys: restore from backup, never commit
- IDE settings: use Settings Sync / Chrome sync

## Manual steps after install
- [ ] `gh auth login`
- [ ] Sign in to Chrome, Spotify, JetBrains (licenses)
- [ ] Restore SSH keys, set git identity
