cask "rapto" do
  version "6.12"
  sha256 "2089009c98347027cebbeeea7cf9a43da9abc04023edb162eac223ff5872ea74"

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
