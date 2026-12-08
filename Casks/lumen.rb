cask "lumen" do
  version "0.2.2"
  sha256 "b54328f15f7d167c44fe6b38953b35ab9ec4143c8396d0c606baea8af562d11c"

  url "https://github.com/chris-reusch/lumen/releases/download/v#{version}/Lumen-#{version}.zip"
  name "Lumen"
  desc "Menu-bar screenshot tool: capture a region, mark it up, copy or save"
  homepage "https://github.com/chris-reusch/lumen"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Lumen.app"

  # Lumen isn't notarized, so macOS would refuse to open it the first time;
  # clearing the quarantine flag lets it open like a locally built app.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Lumen.app"]
  end

  uninstall quit: "app.lumen.screenshot"

  zap trash: [
    "~/Library/Application Support/app.lumen.screenshot",
    "~/Library/Caches/app.lumen.screenshot",
    "~/Library/Preferences/app.lumen.screenshot.plist",
  ]
end
