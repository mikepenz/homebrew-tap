cask "devq-live" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.0"
  sha256 arm:   "2ed57f6a8338ba7709383c2e35ea4c186dfca53f30f8b0478ce436e8da222a5a",
         intel: "0b7a445fe26e752701387dd0a74ce02dc31d76b0cbddf8c34c7cc20cc1c3a002"

  url "https://github.com/mikepenz/agent-device-orchestrator/releases/download/v#{version}/devq-live-#{version}-#{arch}-apple-darwin.tar.gz"
  name "devq live"
  desc "Live dashboard for devq, the shared Android device queue for AI agents"
  homepage "https://github.com/mikepenz/agent-device-orchestrator"

  # The app only reads the queue (~/.devq) that the devq CLI writes.
  depends_on formula: "mikepenz/tap/devq"
  depends_on :macos

  app "devq-live-#{version}-#{arch}-apple-darwin/devq-live.app"
end
