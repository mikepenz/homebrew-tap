cask "devq-live" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.3.1"
  sha256 arm:   "1c5b221b5dc55884d2f7f14efa879025c9f68ef8b425fadbfa6914637e9e3bfd",
         intel: "f75b9a958b6d3ce5713782d8dce2a5fc497aa3107d92de64d27a854d35213fa9"

  url "https://github.com/mikepenz/agent-device-orchestrator/releases/download/v#{version}/devq-live-#{version}-#{arch}-apple-darwin.tar.gz"
  name "devq live"
  desc "Live dashboard for devq, the shared Android device queue for AI agents"
  homepage "https://github.com/mikepenz/agent-device-orchestrator"

  # The app only reads the queue (~/.devq) that the devq CLI writes.
  depends_on formula: "mikepenz/tap/devq"
  depends_on :macos

  app "devq-live-#{version}-#{arch}-apple-darwin/devq-live.app"
end
