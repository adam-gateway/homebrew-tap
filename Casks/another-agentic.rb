cask "another-agentic" do
  version "0.80.1"

  on_arm do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.80.1/another-agentic_0.80.1_macos_arm64.dmg"
    sha256 "6254d5ca8c16a3e240701f1ca9a481e546f7626979adeab1ce86a0a096feeb9b"
  end

  on_intel do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.80.1/another-agentic_0.80.1_macos_x64.dmg"
    sha256 "2755616c23f767a774639619402529bd2592c596ce222d7e6c89b2cfb3379d43"
  end

  name "another-agentic"
  desc "Desktop chat for another-agentic-system"
  homepage "https://github.com/vymalo/another-agentic-system"

  app "another-agentic.app"
end
