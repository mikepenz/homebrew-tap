class Devq < Formula
  desc "Serialise access to shared Android devices between AI agents"
  homepage "https://github.com/mikepenz/agent-device-orchestrator"
  version "0.5.1"
  license "Apache-2.0"

  base = "https://github.com/mikepenz/agent-device-orchestrator/releases/download/v#{version}/devq-#{version}"
  on_macos do
    on_arm do
      url "#{base}-aarch64-apple-darwin.tar.gz"
      sha256 "45f60f4a112bf7e09655d4fc41a71dfb1aeb2c7ba9d097ca3032c66d5381e969"
    end
    on_intel do
      url "#{base}-x86_64-apple-darwin.tar.gz"
      sha256 "c1e36ba109e40792e5716cde33681233af09d4a313a0c7cdb8969bf247c5e975"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d23c5beefcf33b2fb289726a734cdac9312ff7e925342a063b48e3c862d769a5"
    end
    on_intel do
      url "#{base}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dcfe300d777a4d7e0f56946d33e5577a1c4ba9e96ce1720315b044fa78e97d1c"
    end
  end

  def install
    bin.install "devq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devq --version")
  end
end
