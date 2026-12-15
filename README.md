# Homebrew Tap

Homebrew tap for installing:

| Package | Type | Description |
| --- | --- | --- |
| [netplotter](https://github.com/alptekinsunnetci/netplotter) | Formula | netplotter |
| [macSFTPClient](https://github.com/alptekinsunnetci/macSFTPClient) | Cask | Native macOS SFTP, FTP and FTPS client |

## Installing netplotter

To install netplotter, run:
```bash
brew tap alptekinsunnetci/tap
brew install netplotter
```

## Installing macSFTPClient

macSFTPClient is a macOS app (macOS 13 Ventura or later, Apple silicon and Intel), so it is installed as a cask:
```bash
brew tap alptekinsunnetci/tap
brew install --cask macsftpclient
```

Or in one step: `brew install --cask alptekinsunnetci/tap/macsftpclient`

The app is not notarized by Apple; the cask removes the quarantine flag after installing, so it opens without a Gatekeeper warning. To update or remove it:
```bash
brew upgrade --cask macsftpclient
brew uninstall --cask macsftpclient        # keeps your settings
brew uninstall --zap --cask macsftpclient  # also deletes its settings folder
```

## Computing SHA256

To compute the SHA256 checksum for a file, run:
```bash
shasum -a 256 path/to/your/file
```

Make sure to update the Formula with the correct SHA256 values once computed.

For a new macSFTPClient release, update `version` and `sha256` in `Casks/macsftpclient.rb`; the checksum is also in the release's `SHA256SUMS.txt`.
