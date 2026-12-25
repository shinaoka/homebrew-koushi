cask "koushi" do
  version "0.42.5"
  sha256 "3af598c46e3d5640b84f824d61455b3e02397e48a27fdd7b31e5298c473b464f"

  url "https://github.com/shinaoka/koushi-matrix/releases/download/v#{version}/Koushi-macos-arm64.dmg"
  name "Koushi"
  desc "Desktop client for the Matrix chat network"
  homepage "https://github.com/shinaoka/koushi-matrix"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Koushi.app"

  uninstall quit: "chat.koushi.desktop"

  # The message store in ~/Library/Application Support/koushi-desktop is left alone on purpose:
  # it can hold the only copy of encryption keys.
  zap trash: [
    "~/Library/Caches/chat.koushi.desktop",
    "~/Library/Preferences/chat.koushi.desktop.plist",
    "~/Library/WebKit/chat.koushi.desktop",
  ]
end
