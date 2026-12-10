cask "rapto" do
  version "6.9"
  sha256 "846ab930abd31221cb96c239a64b6722a639983892107c9c8bd05b6b77bb63fe"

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
