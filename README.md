# Homebrew tap for Tika Crazy's apps

```bash
brew install --cask tikacrazy/tap/taskline
brew install --cask tikacrazy/tap/menuline
```

| App | What it does |
|---|---|
| [Taskline](https://github.com/tikacrazy/taskline) | A Windows-style taskbar for macOS |
| [Menuline](https://github.com/tikacrazy/menuline) | Hide the menu bar icons you don't need |

Update with `brew upgrade --cask taskline menuline`.

**Note:** these apps are free and not notarized by Apple. The casks remove the quarantine flag after installing so macOS opens them without the "can't verify the developer" warning. If you prefer to approve them yourself, download them from the GitHub releases instead.

For maintainers: after publishing a release, run `./update.sh taskline` (or `menuline`) and commit.
