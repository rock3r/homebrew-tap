# rock3r's Homebrew tap

| Cask | What it installs |
|---|---|
| `headroom-quotas` | [Headroom](https://github.com/rock3r/headroom), a menu bar app that shows what is left of your AI subscription quotas |
| `toctoc` | [TocToc](https://github.com/rock3r/toctoc), a menu bar app that tells you when 1Password waits for an SSH approval |

## Install Headroom

```bash
brew install --cask rock3r/tap/headroom-quotas
```

Headroom needs macOS 26 or later and a Mac with Apple silicon. It updates itself.

The cask has the name `headroom-quotas` because Homebrew's own `headroom` cask is a different app.
Both apps install as `Headroom.app`, so you can have only one of them in `/Applications`.

## Install TocToc

```bash
brew install --cask rock3r/tap/toctoc
```

TocToc needs macOS 26 or later. It works on Macs with Apple silicon and on Macs with Intel. It updates itself.

## Update a cask

Do this after each release of an app:

1. Set `version` in the file of the cask, for example `Casks/toctoc.rb`.
2. Set `sha256` to the value in the checksum file, which is attached to the GitHub release. For Headroom, this is `headroom-mac-<version>.zip.sha256`. For TocToc, this is `checksums.txt`.
3. Commit and push.
