cask "kiwigauge" do
  version "2.0.0"
  sha256 "913b48200a9654a253bc9be22c83d35db6051c62fa6c2188257f09a1ab4c9917"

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
