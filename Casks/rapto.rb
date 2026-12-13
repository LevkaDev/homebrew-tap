cask "rapto" do
  version "6.10"
  sha256 "3584cdefbafb25211dad66af8ba6769908bc70d81dca48e0ca8d7f063d92e74f"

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
