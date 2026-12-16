# Homebrew tap for Tika Crazy's apps

```bash
brew tap tikacrazy/tap
brew trust tikacrazy/tap        # newer Homebrew versions ask you to trust third-party taps once
brew install --cask taskline menuline crispline clipline shotline fanline
```

| App | What it does |
|---|---|
| [Taskline](https://github.com/tikacrazy/taskline) | A Windows-style taskbar for macOS |
| [Menuline](https://github.com/tikacrazy/menuline) | Hide the menu bar icons you don't need |
| [Crispline](https://github.com/tikacrazy/crispline) | Sharp HiDPI text on external displays |
| [Clipline](https://github.com/tikacrazy/clipline) | Clipboard history in the menu bar |
| [Shotline](https://github.com/tikacrazy/shotline) | Screenshots with annotations and text recognition |
| [Fanline](https://github.com/tikacrazy/fanline) | Temperatures and fan control in the menu bar |

Update with `brew upgrade --cask taskline menuline crispline clipline shotline fanline`.

**Note:** these apps are free and not notarized by Apple. The casks remove the quarantine flag after installing so macOS opens them without the "can't verify the developer" warning. If you prefer to approve them yourself, download them from the GitHub releases instead.

For maintainers: after publishing a release, run `./update.sh taskline` (or `menuline`, `crispline`, `clipline`, `shotline`, `fanline`) and commit.
