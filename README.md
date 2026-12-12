# ZeppLens Homebrew tap

[ZeppLens](https://github.com/benceHornyak/zepplens) is a local archive and dashboard for Amazfit data.

## Installation

The formula targets Apple Silicon Macs and x86-64 Linux. It requires the corresponding [GitHub release](https://github.com/benceHornyak/zepplens/releases) to be available.

```sh
brew install bencehornyak/tap/zepplens
brew test bencehornyak/tap/zepplens
zepplens setup --open
```

To import workout files without signing in, use `zepplens serve --open` and choose Imports. Keep HAR files private and delete them after verification.

## Maintenance

Use the formula from the same successful release workflow as the published tarballs. Verify both SHA-256 values before updating. See the [release checklist](https://github.com/benceHornyak/zepplens/blob/main/docs/launch.md).
