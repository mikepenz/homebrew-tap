class Devq < Formula
  desc "Serialise access to shared Android devices between AI agents"
  homepage "https://github.com/mikepenz/agent-device-orchestrator"
  version "0.3.0"
  license "Apache-2.0"

  base = "https://github.com/mikepenz/agent-device-orchestrator/releases/download/v#{version}/devq-#{version}"
  on_macos do
    on_arm do
      url "#{base}-aarch64-apple-darwin.tar.gz"
      sha256 "ff8e97537f9ff5aa5f5085d26c1202849b9abfb1081c970dab7a78e0749587ba"
    end
    on_intel do
      url "#{base}-x86_64-apple-darwin.tar.gz"
      sha256 "9fa425f48b4ba82a15873b650d9d964b6ea1d16453b3dd38f4947e6c26f4099a"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b4de6db820c5b09b2b4f99a797f5fb4046129d9ddc561cf7dfb57268d3f9e7c"
    end
    on_intel do
      url "#{base}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f95503cc6bb9bafb46333445db317e9b843495b7f2b328b3fc57dc9809bb5b13"
    end
  end

  def install
    bin.install "devq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devq --version")
  end
end
