# Ayyasythz/homebrew-tap

Homebrew formulae and casks for [Ayyasythz](https://github.com/Ayyasythz)'s tools.

```sh
brew install Ayyasythz/tap/bael
brew install --cask Ayyasythz/tap/astaroth
```

| Formula | Description |
|---|---|
| [`bael`](https://github.com/Ayyasythz/bael) | Pre-install guard for npm, pip, cargo, go and more that blocks malicious repos and packages before their code runs |

| Cask | Description |
|---|---|
| [`astaroth`](https://github.com/Ayyasythz/astaroth) | Synced Spotify lyrics in a Dynamic Island-style overlay for macOS (Apple Silicon) |

## Updating a formula

1. Tag and release the new version in the tool's repo.
2. Download the tag tarball and take its checksum:
   ```sh
   curl -sL https://github.com/Ayyasythz/bael/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
   ```
3. Update `url` and `sha256` in `Formula/bael.rb`, then run `brew audit --strict Ayyasythz/tap/bael` and `brew test Ayyasythz/tap/bael`.

## Updating a cask

1. Release the new version with the zipped `.app` attached (see the app's README).
2. Take the checksum of the zip: `shasum -a 256 Astaroth_X.Y.Z_aarch64.zip`.
3. Update `version` and `sha256` in `Casks/astaroth.rb`, then run `brew style Casks/astaroth.rb` and `brew audit --cask Ayyasythz/tap/astaroth`.
