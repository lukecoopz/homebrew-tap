cask "kiwigauge" do
  version "2.2.0"
  sha256 "b0e6875210b218ada3a025a653008f4833c8b03615607371c2616a040a0b7687"

  url "https://github.com/lukecoopz/KiwiGauge/releases/download/v#{version}/KiwiGauge-#{version}.zip"
  name "KiwiGauge"
  desc "macOS menu bar app for monitoring Claude.ai and Grok usage"
  homepage "https://github.com/lukecoopz/KiwiGauge"

  depends_on macos: :sonoma

  app "KiwiGauge.app"

  zap trash: [
    "~/Library/Preferences/com.lukecoopz.KiwiGauge.plist",
    "~/Library/Application Support/com.kiwigauge",
    "~/Library/Containers/com.lukecoopz.KiwiGauge",
    "~/.kiwigauge"
  ]
end
