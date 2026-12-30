class AnotherAgentic < Formula
  desc "Desktop chat for another-agentic-system"
  homepage "https://github.com/vymalo/another-agentic-system"
  depends_on :linux
  on_intel do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.80.1/another-agentic_0.80.1_linux_x64.AppImage", using: :nounzip
    sha256 "87ec60db04cf7d043f7f3546a08367ec3f596587982c4d766dec86485e346c8d"
  end

  on_arm do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.80.1/another-agentic_0.80.1_linux_arm64.AppImage", using: :nounzip
    sha256 "79c16ca23a41fbf646c8489319072e213b267429eaa46e94e11496a4b37e0efb"
  end
  license any_of: ["MIT", "Apache-2.0"]

  def install
    bin.install Dir["another-agentic_0.80.1_linux_*.AppImage"].first => "another-agentic"
    chmod 0755, bin/"another-agentic"
  end
end
