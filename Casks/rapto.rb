cask "rapto" do
  version "6.11"
  sha256 "e224f02a281b4247c9d2dfce1a434683e5f3bc6a438c732067310b8b166efc75"

  url "https://github.com/LevkaDev/Rapto/releases/download/v#{version}/Rapto.dmg"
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
  binary "#{appdir}/Rapto.app/Contents/Helpers/rapto"

  zap trash: [
    "~/Library/Application Support/Rapto",
    "~/Library/Caches/app.rapto.mac",
    "~/Library/HTTPStorages/app.rapto.mac",
    "~/Library/Logs/Rapto",
    "~/Library/Preferences/app.rapto.mac.plist",
    "~/Library/Saved Application State/app.rapto.mac.savedState",
  ]
end
