cask "uphora" do
  version "1.4"
  sha256 "c71110b55e564204206ba04d272abdbe26c4526b27aebd495e8b8e46e0a63c56"

  url "https://github.com/wozlol/Uphora/releases/download/v#{version}/Uphora-#{version}.dmg"
  name "Uphora"
  desc "Free WYSIWYG Markdown and plain text editor"
  homepage "https://woz.lol/uphora/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Uphora.app"

  zap trash: [
    "~/Library/Preferences/lol.woz.uphora.plist",
    "~/Library/Saved Application State/lol.woz.uphora.savedState",
  ]
end
