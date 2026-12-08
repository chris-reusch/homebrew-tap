cask "peek" do
  version "0.1.1"
  sha256 "786347c50c0d1d33ea06b173170648387884f6736ff4a98ac5358bb0474bef32"

  url "https://github.com/chris-reusch/peek/releases/download/v#{version}/Peek-#{version}.zip"
  name "Peek"
  desc "Dock window previews and a window switcher"
  homepage "https://github.com/chris-reusch/peek"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Peek.app"

  # Peek isn't notarized, so macOS would refuse to open it the first time;
  # clearing the quarantine flag lets it open like a locally built app.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Peek.app"]
  end

  uninstall quit: "app.peek.dock"

  zap trash: "~/Library/Preferences/app.peek.dock.plist"
end
