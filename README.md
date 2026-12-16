# Homebrew Tap

Homebrew tap for installing:

| Package | Type | Description |
| --- | --- | --- |
| [netplotter](https://github.com/alptekinsunnetci/netplotter) | Formula | netplotter |
| [Portolan](https://github.com/alptekinsunnetci/Portolan) | Cask | Native macOS SFTP, FTP and FTPS client with an SSH terminal and Remote Desktop (formerly macSFTPClient) |

> **Homebrew 7 and later** loads packages from third-party taps only after they are trusted. If `brew install` answers "Refusing to load … from untrusted tap", trust this tap once and run the command again:
> ```bash
> brew trust alptekinsunnetci/tap
> ```

## Installing netplotter

To install netplotter, run:
```bash
brew tap alptekinsunnetci/tap
brew install netplotter
```

## Installing Portolan

Portolan is a macOS app (macOS 13 Ventura or later, Apple silicon and Intel), so it is installed as a cask:
```bash
brew install --cask alptekinsunnetci/tap/portolan
```

The full name taps this repository and trusts the cask, so no separate `brew tap` or `brew trust` is needed. Once the tap is trusted, `brew install --cask portolan` works as well.

The app is not notarized by Apple; the cask removes the quarantine flag after installing, so it opens without a Gatekeeper warning. To update or remove it:
```bash
brew upgrade --cask portolan
brew uninstall --cask portolan        # keeps your settings
brew uninstall --zap --cask portolan  # also deletes its settings folder
```

Portolan was called macSFTPClient up to version 1.1. `cask_renames.json` maps the old `macsftpclient` cask to `portolan`, so after `brew update` an existing installation moves to the new name with `brew upgrade --cask`. Removing the old cask without `--zap` and installing the new one works too:
```bash
brew uninstall --cask macsftpclient
brew install --cask alptekinsunnetci/tap/portolan
```
On its first start the app takes over the old connections, settings and Keychain passwords.

## Computing SHA256

To compute the SHA256 checksum for a file, run:
```bash
shasum -a 256 path/to/your/file
```

Make sure to update the Formula with the correct SHA256 values once computed.

For a new Portolan release, update `version` and `sha256` in `Casks/portolan.rb`; the checksum is in the release's `SHA256SUMS.txt` and on the page of the workflow run that built it.
