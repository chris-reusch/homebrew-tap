cask "yonder" do
  version "0.1.1"
  sha256 "f1a959c313044c4d14171f94094297e01d76be1954ed30869c3e606e62a02db6"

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
