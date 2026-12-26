cask "koushi" do
  version "0.42.6"
  sha256 "1bfb20b63bff009c71794a90eb7884025c31fa70fc331ca0e55ad9e786749225"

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
