cask "devq-live" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "cfdaebab1c6d449a601383fd711833fa27afdecdbf18e6f14fb75681a4b038d4",
         intel: "2fc06f3513c865392bcfb31415c8206ad064151490a6eb14a8305db7d3a55578"

  url "https://github.com/mikepenz/agent-device-orchestrator/releases/download/v#{version}/devq-live-#{version}-#{arch}-apple-darwin.tar.gz"
  name "devq live"
  desc "Live dashboard for devq, the shared Android device queue for AI agents"
  homepage "https://github.com/mikepenz/agent-device-orchestrator"

  # The app only reads the queue (~/.devq) that the devq CLI writes.
  depends_on formula: "mikepenz/tap/devq"
  depends_on :macos

  app "devq-live-#{version}-#{arch}-apple-darwin/devq-live.app"
end
