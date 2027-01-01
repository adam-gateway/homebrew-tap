class AdamAgent < Formula
  desc "Serve an agent folder over A2A: one binary, SQLite on a laptop"
  homepage "https://github.com/adam-gateway/adam-rs"
  version "0.60.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/adam-gateway/adam-rs/releases/download/v0.60.0/adam-agent_0.60.0_darwin_arm64.tar.gz"
      sha256 "531bb5bf1649830b8c72abf465f450091faf3aacbab67fa6e069e5e61857c71d"
    end

    on_intel do
      url "https://github.com/adam-gateway/adam-rs/releases/download/v0.60.0/adam-agent_0.60.0_darwin_amd64.tar.gz"
      sha256 "86980eecf87f1f071479070de7fbeb85f8b241e592e0a768521644ef5a7eab94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adam-gateway/adam-rs/releases/download/v0.60.0/adam-agent_0.60.0_linux_arm64.tar.gz"
      sha256 "7bf9a548e0b738864958ad0b7f31397c9b7a07cb90739f6018c4bb6b538ae119"
    end

    on_intel do
      url "https://github.com/adam-gateway/adam-rs/releases/download/v0.60.0/adam-agent_0.60.0_linux_amd64.tar.gz"
      sha256 "39343fdf2f61021d5f205b63648de591838d7f82d2cc98e3cf037809bd2e47ef"
    end
  end

  def install
    bin.install "adam-agent"
  end

  test do
    system bin/"adam-agent", "--version"
  end
end
