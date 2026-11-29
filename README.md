# Grafy Homebrew tap

Grafy Desktop for Linux, through [Homebrew](https://brew.sh).

```sh
brew install --cask grafyai/tap/grafy
```

Or, to install and update it by its short name:

```sh
brew tap grafyai/tap
brew trust --cask grafyai/tap/grafy
brew install --cask grafy
```

This needs Homebrew 6.0 or later, on Linux (x86-64). Homebrew asks you to
trust a cask that comes from a tap other than its own: naming the cask in full,
as in the first command, trusts it; with the short name, `brew trust` does.

The cask installs Grafy as an AppImage with its menu entry and icon. Grafy
keeps itself up to date: when a new version has downloaded, it offers
**Restart to update**. `brew uninstall --cask --zap grafy` also removes its
settings (`~/.config/Grafy`).

Other ways to install Grafy, including Windows and the phone apps, are at
[grafy.ai/downloads](https://grafy.ai/downloads).

The cask is updated automatically each time a new version of
[Grafy Desktop](https://github.com/GrafyAI/grafy-desktop) is released, and
every change to it is checked with Homebrew's own audit and installed on Linux
before it is relied on ([Cask checks](.github/workflows/tests.yml)).
