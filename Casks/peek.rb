cask "peek" do
  version "0.1.3"
  sha256 "fac1aab69d5df9d455607e7d1867d3079e695334a7e3ee9bfd8bc19f5ed693c6"

  url "https://github.com/chris-reusch/peek/releases/download/v#{version}/Peek-#{version}.zip"
  name "Peek"
  desc "Dock window previews and a window switcher"
  homepage "https://github.com/chris-reusch/peek"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Peek.app"

  # Peek isn't notarized, so macOS would refuse to open it the first time;
  # clearing the quarantine flag lets it open like a locally built app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Peek.app"]
  end

  uninstall quit: "app.peek.dock"

  zap trash: "~/Library/Preferences/app.peek.dock.plist"
end
