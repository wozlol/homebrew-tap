cask "straightlinedrag" do
  version "0.1.0"
  sha256 "d6622e13e05f6a6d0ab55d57f3cee41e8a8ffd496d5090220c8c0683c51a01f6"

  url "https://github.com/wozlol/StraightLineDrag/releases/download/the_beginning/StraightLineDrag-#{version}-arm64.dmg"
  name "StraightLineDrag"
  desc "Hotkey that drags the mouse in a perfectly straight line"
  homepage "https://github.com/wozlol/StraightLineDrag"

  livecheck do
    skip "Release tag is not a version number"
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "StraightLineDrag.app"

  zap trash: [
    "~/Library/Application Support/StraightLineDrag",
    "~/Library/Preferences/com.electron.straightlinedrag.plist",
  ]
end
