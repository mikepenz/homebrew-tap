class Devq < Formula
  desc "Serialise access to shared Android devices between AI agents"
  homepage "https://github.com/mikepenz/agent-device-orchestrator"
  version "0.4.0"
  license "Apache-2.0"

  base = "https://github.com/mikepenz/agent-device-orchestrator/releases/download/v#{version}/devq-#{version}"
  on_macos do
    on_arm do
      url "#{base}-aarch64-apple-darwin.tar.gz"
      sha256 "c1c82511245bcddf304a1d7ca7b0ed83198a2055f2df97d10aea2a81c43a5e20"
    end
    on_intel do
      url "#{base}-x86_64-apple-darwin.tar.gz"
      sha256 "3ac54b43fc7f45072218da0f7b1c187d28846ffb7aae22de7921eed5edf82e0f"
    end
  end
  on_linux do
    on_arm do
      url "#{base}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "615b884461e6520dadd83306ba56efb2a5abfff0c32c03e7d56a9de07df14b9e"
    end
    on_intel do
      url "#{base}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e59cbcf7230e85a7a85df118d4debb74978af4bc971bd7bf77dd36c6f59a8998"
    end
  end

  def install
    bin.install "devq"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devq --version")
  end
end
