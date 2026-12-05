# Homebrew Tap for LevkaDev

Official [Homebrew](https://brew.sh) tap for [Rapto](https://rapto.app) and other macOS apps by LevkaDev.

## Install Rapto

```bash
brew install --cask levkadev/tap/rapto
```

Or tap first and install:

```bash
brew tap levkadev/tap
brew install --cask rapto
```

## Upgrade

Rapto includes built-in updates via Sparkle (*Check for Updates…*). You can also upgrade via Homebrew:

```bash
brew upgrade --cask rapto
```

## Uninstall

```bash
brew uninstall --cask rapto
```

To also remove preferences, logs, and Application Support files:

```bash
brew uninstall --zap --cask rapto
```
