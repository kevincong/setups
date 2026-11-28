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

## Apps
- Chrome, Spotify, Sublime Text, IntelliJ IDEA, PyCharm, VirtualBox

## CLI and dev tools
- git + GitHub CLI (`gh`), Docker, kubectl, minikube, helm, vim, maven

## Language runtimes (to confirm)
- JDK (needed by maven and IntelliJ), Python (PyCharm), Node (if used)

## Config to restore
- `~/.gitconfig`, `~/.vimrc`, shell rc, `~/.m2/settings.xml`, `~/.kube/config`
- SSH/GPG keys: restore from backup, never commit
- IDE settings: use Settings Sync / Chrome sync

## Manual steps after install
- [ ] `gh auth login`
- [ ] Launch Docker Desktop once to finish setup
- [ ] Allow VirtualBox kernel extension in System Settings > Privacy & Security
- [ ] Sign in to Chrome, Spotify, JetBrains (licenses)
- [ ] Restore SSH keys, set git identity
