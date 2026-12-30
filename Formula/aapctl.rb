class Aapctl < Formula
  desc "Command line of another-agentic-platform"
  homepage "https://github.com/vymalo/another-agentic-platform"
  version "0.27.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.27.1/aapctl_0.27.1_darwin_arm64.tar.gz"
      sha256 "eef5ed5ade9563e79fffd9b632554ae069df9dd577abd9598d6c54e3570b7e34"
    end

    on_intel do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.27.1/aapctl_0.27.1_darwin_x86_64.tar.gz"
      sha256 "70e02ce82297c974c0adcc54b334c347385d643f584b970ab65fcce172903ab8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.27.1/aapctl_0.27.1_linux_aarch64.tar.gz"
      sha256 "82f4417879720632d0aecddb135d9dcf5c3a90e08d2fb0a3d6c0e5507a93600a"
    end

    on_intel do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.27.1/aapctl_0.27.1_linux_x86_64.tar.gz"
      sha256 "85973b33b5433b621f45496cba14bddfa756384370746cee1cd79b7741b72317"
    end
  end

  def install
    bin.install "aapctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aapctl --version")
  end
end
