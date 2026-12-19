cask "uphora" do
  version "1.2"
  sha256 "b95f9b14118a6c6b9d823855d5863dbbc9ae903f9eacbda4e56f5dd558893d60"

  url "https://github.com/wozlol/Uphora/releases/download/v#{version}/Uphora-#{version}.dmg"
  name "Uphora"
  desc "Free WYSIWYG Markdown and plain text editor"
  homepage "https://woz.lol/uphora/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "Uphora.app"

  zap trash: [
    "~/Library/Preferences/lol.woz.uphora.plist",
    "~/Library/Saved Application State/lol.woz.uphora.savedState",
  ]
end
