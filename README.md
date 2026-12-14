# bullockrm/tap

Homebrew formulae by [bullockrm](https://github.com/bullockrm).

## AudioHub

A macOS menu bar app for routing audio: virtual devices, per-app routing and a parametric EQ on every output.
Source and documentation: [bullockrm/audiohub](https://github.com/bullockrm/audiohub).

```sh
brew install bullockrm/tap/audiohub
ln -sfn "$(brew --prefix)/opt/audiohub/AudioHub.app" /Applications/AudioHub.app
open /Applications/AudioHub.app
```

Then open AudioHub's **Setup** tab and click **Install driver…**. Homebrew builds AudioHub from source on your Mac
(about a minute, Command Line Tools only).

## Updating a formula (maintainer notes)

1. Tag a release in the app repo, e.g. `git tag -a v1.0.1 -m "AudioHub 1.0.1" && git push origin v1.0.1`.
2. Get the checksum: `curl -sL https://codeload.github.com/bullockrm/audiohub/tar.gz/refs/tags/v1.0.1 | shasum -a 256`.
3. Update `url`, `version` and `sha256` in `Formula/audiohub.rb`, commit and push.
