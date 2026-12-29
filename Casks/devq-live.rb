cask "devq-live" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.1"
  sha256 arm:   "ae18ad5ac2bf939a6f73115cc8a2cdde7e116435393010918cf6239830099833",
         intel: "92f64d3090b51fbc9190274fb52714c117363b90787cf6be259bc0b97a96b49a"

  url "https://github.com/mikepenz/agent-device-orchestrator/releases/download/v#{version}/devq-live-#{version}-#{arch}-apple-darwin.tar.gz"
  name "devq live"
  desc "Live dashboard for devq, the shared Android device queue for AI agents"
  homepage "https://github.com/mikepenz/agent-device-orchestrator"

  # The app only reads the queue (~/.devq) that the devq CLI writes.
  depends_on formula: "mikepenz/tap/devq"
  depends_on :macos

  app "devq-live-#{version}-#{arch}-apple-darwin/devq-live.app"
end
