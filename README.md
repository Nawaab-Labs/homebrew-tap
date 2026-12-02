# Nawaab Labs Homebrew tap

[Homebrew](https://brew.sh) casks for Nawaab Labs apps.

## Better University (desktop app, macOS)

```bash
brew install --cask nawaab-labs/tap/better-university
```

This downloads the signed and notarized `.dmg` for your Mac (Apple silicon or
Intel) from the
[Releases page](https://github.com/Nawaab-Labs/university-social-apps/releases)
of `university-social-apps` and checks it against the SHA-256 recorded in the
cask. It needs macOS 13 (Ventura) or newer.

Builds are still test builds, published as GitHub pre-releases. The cask follows
the newest `desktop-v*` release.

```bash
brew upgrade --cask nawaab-labs/tap/better-university     # update
brew uninstall --cask nawaab-labs/tap/better-university   # remove the app
brew uninstall --zap --cask nawaab-labs/tap/better-university   # also remove its data
```

`--zap` deletes the app's saved portal details, fetched records and sign-in on
this computer.

## How the cask stays current

`Casks/better-university.rb` is not edited by hand. When the "Desktop test build"
workflow in `university-social-apps` finishes, a second workflow there reads that
release's `SHA256SUMS.txt` and pushes the new version and checksums here.

## License

The app is not stored in this repository, and nothing here licenses it. It is
published under [PolyForm Strict 1.0.0](https://polyformproject.org/licenses/strict/1.0.0)
in `university-social-apps`. The files in this repository (the cask and this
README) are under the MIT License in [LICENSE](LICENSE).
