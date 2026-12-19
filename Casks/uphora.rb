cask "uphora" do
  version "1.5"
  sha256 "15dabfe1161af75b48c0a1757ce1d924ef867afbef0bf8046b913fabab17a8ab"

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
