cask "portolan" do
  version "1.3.0"
  sha256 "899c9d51e8084525f5c61574d25b8305b63abef31b8f2f33928ed9d54ee9f0d0"

  url "https://github.com/alptekinsunnetci/Portolan/releases/download/v#{version}/Portolan-#{version}.dmg"
  name "Portolan"
  desc "SFTP, FTP and FTPS client with SSH terminal, Remote Desktop and folder sync"
  homepage "https://github.com/alptekinsunnetci/Portolan"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Portolan.app"

  # The app is ad-hoc signed, not notarized. Its download is checked against
  # the sha256 above; without the quarantine flag macOS starts it without the
  # "Apple could not verify" warning.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Portolan.app"],
        must_succeed: false
  end

  # Portolan was called macSFTPClient up to version 1.1; its first start
  # moves the old data folder, so the old paths are only leftovers.
  zap trash: [
    "~/Library/Application Support/macSFTPClient",
    "~/Library/Application Support/Portolan",
    "~/Library/Preferences/net.sunnetci.macSFTPClient.plist",
    "~/Library/Preferences/net.sunnetci.Portolan.plist",
    "~/Library/Saved Application State/net.sunnetci.macSFTPClient.savedState",
    "~/Library/Saved Application State/net.sunnetci.Portolan.savedState",
  ]

  caveats <<~EOS
    Portolan is not notarized by Apple. This cask removes the quarantine
    flag after installing, so the app opens without a Gatekeeper warning.

    Passwords saved by the app stay in your login keychain (service
    net.sunnetci.Portolan, and net.sunnetci.macSFTPClient for passwords
    saved before the rename) after uninstalling; delete them in the app
    (Settings > Security) first, or later in Keychain Access.
  EOS
end
