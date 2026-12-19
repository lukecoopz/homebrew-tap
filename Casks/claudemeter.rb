cask "claudemeter" do
  version "1.5.0"
  sha256 "73f66cc4b0fad95ce9afcea9fd51c863cf4b653c0a821286d72d5cf7550d282b"

  url "https://github.com/lukecoopz/ClaudeMeter-1/releases/download/v#{version}/ClaudeMeter-#{version}.zip"
  name "ClaudeMeter"
  desc "macOS menu bar app for monitoring Claude.ai and Grok usage"
  homepage "https://github.com/lukecoopz/ClaudeMeter-1"

  depends_on macos: ">= :sonoma"

  app "ClaudeMeter.app"

  zap trash: [
    "~/Library/Preferences/com.eddmann.ClaudeMeter.plist",
    "~/Library/Application Support/com.claudemeter",
    "~/Library/Containers/com.eddmann.ClaudeMeter",
    "~/.claudemeter"
  ]
end
