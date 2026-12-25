# Homebrew tap for Koushi

The official [Homebrew](https://brew.sh) tap for [Koushi](https://github.com/shinaoka/koushi-matrix), a desktop client for Matrix. It needs macOS 12 or later on Apple Silicon.

```bash
brew install --cask shinaoka/koushi/koushi
```

- **Only stable releases.** Betas are on the [releases page](https://github.com/shinaoka/koushi-matrix/releases).
- **Updates:** a workflow looks for a new stable release every six hours, checks the file against its published checksum, and changes the cask. Koushi also updates itself.
- **Uninstall:** `brew uninstall --cask koushi`. Your messages and encryption keys in `~/Library/Application Support/koushi-desktop` are kept, also with `--zap`.

Please report problems in [koushi-matrix](https://github.com/shinaoka/koushi-matrix/issues).
