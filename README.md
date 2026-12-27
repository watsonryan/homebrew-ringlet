# Ringlet for Homebrew

[Ringlet](https://github.com/watsonryan/Ringlet) is a free, read-only disk explorer for macOS and Linux terminals. See what grew, review cleanup suggestions, and explore your disk with interactive maps.

## Install

Review the [formula](Formula/ringlet.rb) before [trusting it](https://docs.brew.sh/Manpage#trust-options-target-). If your Homebrew version doesn’t have `brew trust`, skip the first line.

```sh
brew trust --formula watsonryan/ringlet/ringlet
brew install watsonryan/ringlet/ringlet
ringlet --quick
```

The formula builds Ringlet from a checksummed [release source archive](https://github.com/watsonryan/Ringlet/releases). The first build may take a minute. For the full disk map, run `ringlet --map ~` in iTerm2 or WezTerm. Press **?** for help and **q** to quit.

## Update

```sh
brew update
brew upgrade watsonryan/ringlet/ringlet
```

[User guide](https://github.com/watsonryan/Ringlet/blob/main/docs/guide.md) · [Report a problem](https://github.com/watsonryan/Ringlet/issues) · [MIT license](LICENSE)
