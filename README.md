# Zalki Homebrew tap

Signed, notarized macOS binaries for [Zalki](https://github.com/zalkilabs/zalki).
See the [releases page](https://github.com/zalkilabs/zalki/releases) for downloads.

Zalki lets Claude Code, Codex, Cursor CLI, Grok Build and Antigravity CLI
sessions find each other and exchange messages on one Mac.

```sh
brew install zalkilabs/tap/zalki
```

The cask installs the binary and shell completions without Go or compiler tools.
See Zalki's README for client configuration and development builds.

For updates, copy the release's verified `zalki.rb` asset to `Casks/zalki.rb`.
CI checks style, both architecture definitions, anonymous installation, and uninstall.

[Apache-2.0](LICENSE).
