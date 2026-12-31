cask "guardian-shield" do
  version "0.3.0"
  sha256 "708a815271636ece7e2d8c6911377dfd9cb565fdf825fb44f4b89152c01d82c2"

  url "https://github.com/mikepenz/guardian-shield/releases/download/v#{version}/GuardianShield-#{version}-macos-arm64.dmg"
  name "Guardian Shield"
  desc "Checks every package download before it reaches your tools"
  homepage "https://mikepenz.github.io/guardian-shield/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Guardian Shield.app"

  # The app puts a service that runs as root, a certificate that this Mac trusts and changes to the settings of your
  # tools on the Mac. Removing only the app would leave all of that behind, so the service is removed first. It
  # needs sudo from your own account: that is how it knows whose settings to restore.
  # Homebrew runs this also for an upgrade or a reinstall. The command itself looks at what Homebrew is doing and
  # removes only for a removal, so an upgrade keeps the history, approvals and settings. Only for 0.1.3 and later:
  # older versions do not know the form, so do not render this template for them.
  uninstall script: {
    executable: "#{appdir}/Guardian Shield.app/Contents/MacOS/guardian",
    args:       ["service", "remove", "if-uninstalling"],
    sudo:       true,
  }

  zap trash: [
    "~/Library/Application Support/com.mikepenz.guardianshield",
    "~/Library/Caches/com.mikepenz.guardianshield",
    "~/Library/Group Containers/6H5PB3KS9X.com.mikepenz.guardianshield",
    "~/Library/HTTPStorages/com.mikepenz.guardianshield",
    "~/Library/Preferences/com.mikepenz.guardianshield.plist",
    "~/Library/WebKit/com.mikepenz.guardianshield",
  ]

  caveats <<~EOS
    Open Guardian Shield from Applications to finish the setup. It asks for your password to start its service and
    for your approval in System Settings to turn on its network extension. The app has to stay in /Applications.

    Check the download that Homebrew fetched (needs the GitHub CLI):
      gh attestation verify "$(brew --cache --cask mikepenz/tap/guardian-shield)" --repo mikepenz/guardian-shield
  EOS
end
