cask "devq-live" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "17a609596f826563bc1c989e733e8b8a4d9808afa53c60fc8e67f0518bd70126",
         intel: "339fbcc41acf9b5ec225ce6aedb0640e45cb112eed3e5b935e7e658ebbf5a500"

  url "https://github.com/mikepenz/agent-device-orchestrator/releases/download/v#{version}/devq-live-#{version}-#{arch}-apple-darwin.tar.gz"
  name "devq live"
  desc "Live dashboard for devq, the shared Android device queue for AI agents"
  homepage "https://github.com/mikepenz/agent-device-orchestrator"

  # The app only reads the queue (~/.devq) that the devq CLI writes.
  depends_on formula: "mikepenz/tap/devq"
  depends_on :macos

  app "devq-live-#{version}-#{arch}-apple-darwin/devq-live.app"
end
