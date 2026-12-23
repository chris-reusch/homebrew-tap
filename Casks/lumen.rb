cask "lumen" do
  version "0.2.3"
  sha256 "b8b8c741284856df8a93d7ef1a3a60eb55b98dc41fdb8c4fea9742d5de203163"

  url "https://github.com/chris-reusch/lumen/releases/download/v#{version}/Lumen-#{version}.zip"
  name "Lumen"
  desc "Menu-bar screenshot tool: capture a region, mark it up, copy or save"
  homepage "https://github.com/chris-reusch/lumen"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Lumen.app"

  # Lumen isn't notarized, so macOS would refuse to open it the first time;
  # clearing the quarantine flag lets it open like a locally built app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Lumen.app"]
  end

  uninstall quit: "app.lumen.screenshot"

  zap trash: [
    "~/Library/Application Support/app.lumen.screenshot",
    "~/Library/Caches/app.lumen.screenshot",
    "~/Library/Preferences/app.lumen.screenshot.plist",
  ]
end
