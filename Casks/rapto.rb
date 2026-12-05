cask "rapto" do
  version "6.7"
  sha256 "8eecdb7b60fd32c0f901e8095181f844d17afba66a671395062fb23c43d90f49"

  url "https://github.com/LevkaDev/Rapto/releases/download/v#{version}/Rapto.dmg",
      verified: "github.com/LevkaDev/Rapto/"
  name "Rapto"
  desc "Tiling window manager with layouts, window groups, and Desktops Bar"
  homepage "https://rapto.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Rapto.app"

  zap trash: [
    "~/Library/Application Support/Rapto",
    "~/Library/Caches/app.rapto.mac",
    "~/Library/HTTPStorages/app.rapto.mac",
    "~/Library/Logs/Rapto",
    "~/Library/Preferences/app.rapto.mac.plist",
    "~/Library/Saved Application State/app.rapto.mac.savedState",
  ]
end
