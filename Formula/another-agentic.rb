class AnotherAgentic < Formula
  desc "Desktop chat for another-agentic-system"
  homepage "https://github.com/adam-gateway/adam-system"
  depends_on :linux
  on_intel do
    url "https://github.com/adam-gateway/adam-system/releases/download/v0.83.0/another-agentic_0.83.0_linux_x64.AppImage", using: :nounzip
    sha256 "4304ca7f1a0f7098ed8cd9e91800e41fee6cb56764c17205f1816ec67a86d1c0"
  end

  on_arm do
    url "https://github.com/adam-gateway/adam-system/releases/download/v0.83.0/another-agentic_0.83.0_linux_arm64.AppImage", using: :nounzip
    sha256 "1759ffe05fefd5846adabb922f91bfa72be23d12985277d81c48855368ba4c97"
  end
  license any_of: ["MIT", "Apache-2.0"]

  def install
    bin.install Dir["another-agentic_0.83.0_linux_*.AppImage"].first => "another-agentic"
    chmod 0755, bin/"another-agentic"
  end
end
