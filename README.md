# bullockrm/tap

Homebrew formulae by [bullockrm](https://github.com/bullockrm).

## AudioHub

A macOS menu bar app for routing audio: virtual devices, per-app routing and a parametric EQ on every output.
Source and documentation: [bullockrm/audiohub](https://github.com/bullockrm/audiohub).

```sh
brew install bullockrm/tap/audiohub
audiohub-setup
```

Homebrew builds AudioHub from source on your Mac (about a minute, Command Line Tools only). `audiohub-setup` puts it
in Applications, installs the audio driver (asks for your password) and opens it in the menu bar. Run it again after
`brew upgrade audiohub`. To remove: `audiohub-setup --uninstall && brew uninstall audiohub`.

## Updating a formula (maintainer notes)

1. Tag a release in the app repo, e.g. `git tag -a v1.0.1 -m "AudioHub 1.0.1" && git push origin v1.0.1`.
2. Get the checksum: `curl -sL https://codeload.github.com/bullockrm/audiohub/tar.gz/refs/tags/v1.0.1 | shasum -a 256`.
3. Update `url`, `version` and `sha256` in `Formula/audiohub.rb`, commit and push.
