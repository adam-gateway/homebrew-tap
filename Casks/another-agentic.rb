cask "another-agentic" do
  version "0.83.0"

  on_arm do
    url "https://github.com/adam-gateway/adam-system/releases/download/v0.83.0/another-agentic_0.83.0_macos_arm64.dmg"
    sha256 "abe7d5366b714d77365387316b3db71a73001a5b6f07288c0797fadb2eb9355e"
  end

  on_intel do
    url "https://github.com/adam-gateway/adam-system/releases/download/v0.83.0/another-agentic_0.83.0_macos_x64.dmg"
    sha256 "1a2765cfd5fcb15de093362f36cfcea854e29821a01cc2ed560e9f5c1dc2dd74"
  end

  name "another-agentic"
  desc "Desktop chat for another-agentic-system"
  homepage "https://github.com/adam-gateway/adam-system"

  app "another-agentic.app"
end
