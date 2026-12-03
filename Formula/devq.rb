class Devq < Formula
  desc "Serialise access to shared Android devices between AI agents"
  homepage "https://github.com/mikepenz/agent-device-orchestrator"
  version "0.3.1"
  license "Apache-2.0"

  base = "https://github.com/mikepenz/agent-device-orchestrator/releases/download/v#{version}/devq-#{version}"
  on_macos do
    on_arm do
      url "#{base}-aarch64-apple-darwin.tar.gz"
      sha256 "e5f15fa8f54f02601c0a3df94eb865c0d9883e70aac360a1c9edd4e6c94fa00d"
    end
    on_intel do
      url "#{base}-x86_64-apple-darwin.tar.gz"
      sha256 "8c5315de8b09fc80856a538cffb2355ec8593ef416f71a095d719f4fe087cf97"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8934e5a968ae2881cd68f9f52c94a26a03120a38d42258290a68c69e8cdd4699"
    end
    on_intel do
      url "#{base}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb1663e5044e868c9ad5b59e38be055f2b1b900637807bd89d29d7e65bcbe210"
    end
  end

  def install
    bin.install "devq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devq --version")
  end
end
