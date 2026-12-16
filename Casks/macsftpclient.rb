cask "macsftpclient" do
  version "1.1.0"
  sha256 "7e53d41b597f4b738a4069bb6fb4dfcadb5cfcaa6033c8474e248e5f6a0306dc"

  url "https://github.com/alptekinsunnetci/macSFTPClient/releases/download/v#{version}/macSFTPClient-#{version}.dmg"
  name "macSFTPClient"
  desc "SFTP, FTP and FTPS client with SSH terminal, remote editor and folder sync"
  homepage "https://github.com/alptekinsunnetci/macSFTPClient"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "macSFTPClient.app"

  # The app is ad-hoc signed, not notarized. Its download is checked against
  # the sha256 above; without the quarantine flag macOS starts it without the
  # "Apple could not verify" warning.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/macSFTPClient.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/macSFTPClient",
    "~/Library/Preferences/net.sunnetci.macSFTPClient.plist",
    "~/Library/Saved Application State/net.sunnetci.macSFTPClient.savedState",
  ]

  caveats <<~EOS
    macSFTPClient is not notarized by Apple. This cask removes the quarantine
    flag after installing, so the app opens without a Gatekeeper warning.

    Passwords saved by the app stay in your login keychain (service
    net.sunnetci.macSFTPClient) after uninstalling; delete them in the app
    (Settings > Security) first, or later in Keychain Access.
  EOS
end
