# homebrew-tap

Homebrew tap for [OpenASR](https://github.com/QuintinShaw/openasr), a
local-first, fail-closed speech-to-text CLI (no cloud, no telemetry).

## Install

```sh
brew install quintinshaw/tap/openasr
```

## Supported platforms

- macOS (Apple Silicon / arm64)
- Linux (x86_64, arm64)

For other platforms, or to install without Homebrew, see the
[release page](https://github.com/QuintinShaw/openasr/releases) or the
one-line installer described in the main repo's README.

## Updating

The formula in `Formula/openasr.rb` is kept in sync with tagged releases of
[QuintinShaw/openasr](https://github.com/QuintinShaw/openasr) by that repo's
release workflow.

On Apple Silicon with macOS 15 or later, Homebrew can pour a bottle of the
released CLI without setting up a source build. Linux keeps using its
architecture-specific release archive.

The tap builds the macOS bottle with `brew install --build-bottle` and
`brew bottle` when the upstream workflow updates the formula. It tests a
fresh pour, compares the installed executable with the checksummed upstream
archive, then publishes the bottle in this tap's Releases and pins its digest
in the formula. The version guard keeps a previous release's bottle out of
the interval between the formula update and the new bottle becoming available.
