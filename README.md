# FICO® CLI Homebrew tap

The [Homebrew](https://brew.sh/) formula of the FICO® CLI, `fico`, on macOS
(Apple Silicon) and Linux.

```bash
brew install fico-dev/tap/fico
```

To update and uninstall:

```bash
brew upgrade fico
brew uninstall fico
```

`Formula/fico.rb` is generated: the release workflow of
[fico-dev/cli](https://github.com/fico-dev/cli) writes it from
`packaging/homebrew/fico.rb` there, and replaces it with each stable release.
Changes to the formula go to that template, in fico-dev/cli.
