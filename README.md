# himkit/homebrew-tap

Homebrew tap for macOS apps by [@himkit](https://github.com/himkit).

| Cask | What it is | Source |
|---|---|---|
| [`claude-accounts`](Casks/claude-accounts.rb) | Menu bar app that switches the Claude desktop app between accounts | [himkit/claude-accounts](https://github.com/himkit/claude-accounts) |
| [`openkey`](Casks/openkey.rb) | Vietnamese input method, macOS fork with event-tap and terminal fixes | [himkit/openkey-macos](https://github.com/himkit/openkey-macos) |

Neither app is notarized; each section says how its cask handles the macOS quarantine flag.

## Claude Accounts

[Claude Accounts](https://github.com/himkit/claude-accounts) is an unofficial macOS
menu bar app that switches the Claude desktop app between your accounts with one
click. Release notes: [himkit/claude-accounts releases](https://github.com/himkit/claude-accounts/releases).

Needs macOS 14 or later. The engine is Python, so it also needs the Xcode
Command Line Tools; Homebrew already requires them. Check the current version
with `brew info --cask himkit/tap/claude-accounts`.

### Install

```bash
brew tap himkit/tap
brew trust himkit/tap          # if your Homebrew asks
brew install --cask himkit/tap/claude-accounts
```

> The app is not notarized. Homebrew 5 removed `--no-quarantine` from its commands
> (current Homebrew refuses the flag), so the cask removes the quarantine flag itself
> after every install and upgrade. Without that, macOS refuses to open the app and
> kills the `claude-switch` script.

The app goes to `/Applications` (or your `brew --appdir`), and `claude-switch` is
linked into your Homebrew `bin`. Open the app once; **Open at login** is in its
Settings.

### Update

```bash
brew upgrade --cask himkit/tap/claude-accounts
```

The app's own **Update** button installs a second copy in `~/Applications`. If you
installed with Homebrew, use `brew upgrade` instead. After each release, the
cask's `version` and `sha256` are bumped with `scripts/bump-tap.sh <tag>` in the
app repo.

### Uninstall

`brew uninstall --cask himkit/tap/claude-accounts` keeps your saved logins and
settings. Add `--zap` to remove them too (the profiles under
`~/Library/Application Support/Claude Account Switcher`, the login item and the
preferences). Session backups in `~/Backups/claude-sessions` always stay.

## OpenKey

A macOS-only fork of [OpenKey](https://github.com/tuyenvm/OpenKey) (Vietnamese
input method by Mai Vũ Tuyên, GPL-3.0), [OpenKey for macOS](https://github.com/himkit/openkey-macos).
Source code and release notes:
[himkit/openkey-macos releases](https://github.com/himkit/openkey-macos/releases).

The fork fixes:

- typing that stops working after macOS disables the event tap;
- garbled typing in terminals and TUIs (stray `D` characters, text inserted
  mid-word);
- "Run on startup" on macOS 13+.

Builds are universal (Intel + Apple Silicon) and ad-hoc signed.

Check the current version with `brew info --cask himkit/tap/openkey`.

### Install

```bash
brew tap himkit/tap
brew trust himkit/tap          # if your Homebrew asks
brew install --cask --no-quarantine himkit/tap/openkey
```

> **Use `--no-quarantine`.** This build is ad-hoc signed (not notarized).
> Without the flag, macOS Gatekeeper shows *"OpenKey is damaged and can't be
> opened"* and you must run
> `xattr -d com.apple.quarantine /Applications/OpenKey.app` to fix it.

After installing, grant **Accessibility** permission once:

`System Settings → Privacy & Security → Accessibility → enable OpenKey`

### Update

```bash
brew upgrade --cask himkit/tap/openkey
xattr -d com.apple.quarantine /Applications/OpenKey.app
pkill -x OpenKey; open /Applications/OpenKey.app
```

`brew upgrade` puts the quarantine flag back on the app, so remove it after
every upgrade (or Gatekeeper may report *"OpenKey is damaged"*), then restart
OpenKey so the new version runs. If OpenKey quits right after starting, grant
the Accessibility permission again (see above).
