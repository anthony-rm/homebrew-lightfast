# Lightfast

Homebrew tap for [Lightfast](https://github.com/anthony-rm/lightfast), the macOS apps for Apple Photos:
[Keepers](https://github.com/anthony-rm/keepers) and [Shrinkers](https://github.com/anthony-rm/shrinkers).

```bash
brew tap anthony-rm/lightfast
brew trust --cask anthony-rm/lightfast/keepers
brew install --cask anthony-rm/lightfast/keepers

brew trust --cask anthony-rm/lightfast/shrinkers
brew install --cask anthony-rm/lightfast/shrinkers
```

Both apps are ad-hoc signed and not notarized by Apple: the first launch needs
System Settings → Privacy & Security → Open Anyway.
