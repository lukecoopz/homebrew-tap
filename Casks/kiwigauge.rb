cask "kiwigauge" do
  version "2.1.0"
  sha256 "6b309b7e0412d9eb167c5e0d6f902efc7b97e4804ab973d2e2093c5b6aee5be0"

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
