class AdamAgent < Formula
  desc "Serve an agent folder over A2A: one binary, SQLite on a laptop"
  homepage "https://github.com/vymalo/another-adam-rs"
  version "0.57.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.57.0/adam-agent_0.57.0_darwin_arm64.tar.gz"
      sha256 "6dd7a5616285ee1353a372ef6e244d31e02db04101e96f4dc5d832e535c1cc71"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.57.0/adam-agent_0.57.0_darwin_amd64.tar.gz"
      sha256 "049e15bc2affa0744da13a3b8847ade588d49a02c50ac1d401d51dbde9ce4672"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.57.0/adam-agent_0.57.0_linux_arm64.tar.gz"
      sha256 "c98000640b957ab24e0a0bd4f30b8d8322bf4875d04f8d6496978cd94140f550"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.57.0/adam-agent_0.57.0_linux_amd64.tar.gz"
      sha256 "2f4f279487574400a886e81f1518c118af19919da5474c046cebdbe246dc2de7"
    end
  end

  def install
    bin.install "adam-agent"
  end

  test do
    system bin/"adam-agent", "--version"
  end
end
