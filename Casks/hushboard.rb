cask "hushboard" do
  version "1.0.0"
  sha256 "5df173a3cb6f10759c1b042c450ce078c5f8fde0affd5784f33caea0b97e920d"

  url "https://github.com/tekcify/hushboard/releases/download/v#{version}/Hushboard_#{version}_universal.dmg"
  name "Hushboard"
  desc "Lock the keyboard while you clean it"
  homepage "https://github.com/tekcify/hushboard"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Hushboard.app"

  uninstall launchctl: "app.hushboard.keyhelper",
            quit:      "app.hushboard.desktop",
            delete:    [
              "/Library/PrivilegedHelperTools/app.hushboard.keyhelper",
              "/Library/PrivilegedHelperTools/Hushboard Keyboard Helper.app",
              "/var/run/app.hushboard.keyhelper.sock",
            ]

  zap trash: [
    "~/Library/Application Support/app.hushboard.desktop",
    "~/Library/Caches/app.hushboard.desktop",
    "~/Library/Caches/hushboard",
    "~/Library/LaunchAgents/Hushboard.plist",
    "~/Library/WebKit/app.hushboard.desktop",
  ]
end
