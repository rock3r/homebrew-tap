# rock3r's Homebrew tap

| Cask | What it installs |
|---|---|
| `headroom-quotas` | [Headroom](https://github.com/rock3r/headroom), a menu bar app that shows what is left of your AI subscription quotas |

## Install Headroom

```bash
brew install --cask rock3r/tap/headroom-quotas
```

Headroom needs macOS 26 or later and a Mac with Apple silicon. It updates itself.

The cask has the name `headroom-quotas` because Homebrew's own `headroom` cask is a different app.
Both apps install as `Headroom.app`, so you can have only one of them in `/Applications`.

## Update the cask

Do this after each Headroom release:

1. Set `version` in `Casks/headroom-quotas.rb`.
2. Set `sha256` to the value in `headroom-mac-<version>.zip.sha256`, which is attached to the GitHub release.
3. Commit and push.
