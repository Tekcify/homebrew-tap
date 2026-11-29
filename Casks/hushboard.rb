cask "hushboard" do
  version "1.1.0"
  sha256 "8b07b98393f4755cbf55d53e6611209df42cb541b78cc242ee2a22efc6e17981"

  url "https://cdn.tekcify.com/hushboard/#{version}/Hushboard_#{version}_universal.dmg",
      verified: "cdn.tekcify.com/hushboard/"
  name "Hushboard"
  desc "Lock the keyboard while you clean it"
  homepage "https://github.com/tekcify/hushboard"

  livecheck do
    url "https://cdn.tekcify.com/hushboard/latest.json"
    strategy :json do |json|
      version = json["version"]
      version unless version&.include?("-")
    end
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
