# Partoska Laboratory Homebrew Tap

Official [Homebrew](https://brew.sh) tap for [Partoska Laboratory](https://lab.partoska.com) tools.

## Install

```bash
brew tap partoska/tap
```

## Formulas

| Formula | Description |
|---------|-------------|
| `p6a` | Command-line tool to manage and sync your event photos from Partoska |
| `dpal` | Compact user-space tool for process management (Daemon Pal) |
| `bikini` | Query and edit INI files from the command line |
| `cisivi` | Query and edit CSV files from the command line |
| `liteblob` | Simple, streaming object storage |

### p6a

```bash
brew install partoska/tap/p6a
```

### dpal

```bash
brew install partoska/tap/dpal
```

### bikini

```bash
brew install partoska/tap/bikini
```

### cisivi

```bash
brew install partoska/tap/cisivi
```

### liteblob

```bash
brew install partoska/tap/liteblob
brew services start liteblob   # optional: run the server in the background
```

## Updating

Formulas in this tap are updated automatically by CI on each release. You can pull the latest version with:

```bash
brew update && brew upgrade p6a dpal bikini cisivi liteblob
```

## Links

- [Partoska](https://www.partoska.com)
- [Partoska Laboratory](https://lab.partoska.com)
- [p6a source](https://github.com/partoska/p6a-cmd)
- [Issues](https://github.com/partoska/p6a-cmd/issues)
- [dpal source](https://github.com/partoska/dpal)
- [dpal issues](https://github.com/partoska/dpal/issues)
- [bikini source](https://github.com/partoska/bikini)
- [bikini issues](https://github.com/partoska/bikini/issues)
- [cisivi source](https://github.com/partoska/cisivi)
- [cisivi issues](https://github.com/partoska/cisivi/issues)
- [liteblob source](https://github.com/partoska/liteblob)
- [liteblob issues](https://github.com/partoska/liteblob/issues)
