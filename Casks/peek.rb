cask "peek" do
  version "0.1.0"
  sha256 "17537d73e2981cc56060550470d8d30da5b0ab8e58978e9384011cd0d6738222"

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
