cask "yonder" do
  version "0.1.0"
  sha256 "611828ff8380df5e8003088a7db02a99da53b3f112f1577f3a98a1ce9c6cb53d"

  url "https://github.com/chris-reusch/yonder/releases/download/v#{version}/Yonder-#{version}.zip"
  name "Yonder"
  desc "Reminds you to look away from the screen: 15 seconds every 20 minutes"
  homepage "https://github.com/chris-reusch/yonder"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Yonder.app"

  # Yonder isn't notarized, so macOS would refuse to open it the first time;
  # clearing the quarantine flag lets it open like a locally built app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Yonder.app"]
  end

  uninstall quit: "app.yonder.breaks"

  zap trash: "~/Library/Preferences/app.yonder.breaks.plist"
end
