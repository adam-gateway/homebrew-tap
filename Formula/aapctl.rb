class Aapctl < Formula
  desc "Command line of another-agentic-platform"
  homepage "https://github.com/adam-gateway/adam-platform"
  version "0.33.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/adam-gateway/adam-platform/releases/download/v0.33.0/aapctl_0.33.0_darwin_arm64.tar.gz"
      sha256 "6ea6c5649c53d3d081b323df588f792b46d1d3e306830a9b9db425aa1fbdba06"
    end

    on_intel do
      url "https://github.com/adam-gateway/adam-platform/releases/download/v0.33.0/aapctl_0.33.0_darwin_x86_64.tar.gz"
      sha256 "07030f294b77ca7f512dbfa5fcd049f7d962ebad6f15c1119a963a4cd2331ea8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/adam-gateway/adam-platform/releases/download/v0.33.0/aapctl_0.33.0_linux_aarch64.tar.gz"
      sha256 "5bd616e8ec4576f074a92630c244a9774744b2ee2732ef40a95f1a84069add54"
    end

    on_intel do
      url "https://github.com/adam-gateway/adam-platform/releases/download/v0.33.0/aapctl_0.33.0_linux_x86_64.tar.gz"
      sha256 "310f59c1c2c1b40cd87539d8c4bf54a640558baaefb3813476603265ed2e2918"
    end
  end

  def install
    bin.install "aapctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aapctl --version")
  end
end
