cask "peek" do
  version "0.1.4"
  sha256 "3676dc30d9769b4b01cb2045005c76275292a66090375f8c5f7614a1cd173a7a"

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
