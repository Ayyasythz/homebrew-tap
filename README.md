# Ayyasythz/homebrew-tap

Homebrew formulae for [Ayyasythz](https://github.com/Ayyasythz)'s tools.

```sh
brew install Ayyasythz/tap/bael
```

| Formula | Description |
|---|---|
| [`bael`](https://github.com/Ayyasythz/bael) | Pre-install guard that blocks malicious take-home test repos and npm packages before their code runs |

## Updating a formula

1. Tag and release the new version in the tool's repo.
2. Download the tag tarball and take its checksum:
   ```sh
   curl -sL https://github.com/Ayyasythz/bael/archive/refs/tags/vX.Y.Z.tar.gz | shasum -a 256
   ```
3. Update `url` and `sha256` in `Formula/bael.rb`, then run `brew audit --strict Ayyasythz/tap/bael` and `brew test Ayyasythz/tap/bael`.
