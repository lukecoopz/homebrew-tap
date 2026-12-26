cask "claudemeter" do
  version "1.6.0"
  sha256 "e177bb08b53af154a208e37a02bcdb25018198b078b5ddcd59f2ff349edd89c7"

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
