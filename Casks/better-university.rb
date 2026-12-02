cask "better-university" do
  version "0.1.0-test.10"

  on_arm do
    sha256 "3917f9e299cae114114b45908db445bf54bfad23e93849e37bd7a81929a74ce2"

    url "https://github.com/Nawaab-Labs/university-social-apps/releases/download/desktop-v#{version}/Better-University-#{version}-mac-arm64.dmg",
        verified: "github.com/Nawaab-Labs/university-social-apps/"
  end
  on_intel do
    sha256 "59ff0e203e63f0a3c69402698d4b856be259356cdbe5d31afff9eaa23293ce35"

    url "https://github.com/Nawaab-Labs/university-social-apps/releases/download/desktop-v#{version}/Better-University-#{version}-mac-x64.dmg",
        verified: "github.com/Nawaab-Labs/university-social-apps/"
  end

  name "Better University"
  desc "Menu bar app that reads your college portal records on your own computer"
  homepage "https://github.com/Nawaab-Labs/university-social-apps"

  auto_updates true
  depends_on macos: :ventura

  app "Better University.app"

  uninstall quit: "com.nawaablabs.university.desktop"

  zap trash: [
    "~/Library/Application Support/Better University",
    "~/Library/Caches/com.nawaablabs.university.desktop",
    "~/Library/Caches/com.nawaablabs.university.desktop.ShipIt",
    "~/Library/HTTPStorages/com.nawaablabs.university.desktop",
    "~/Library/Logs/Better University",
    "~/Library/Preferences/com.nawaablabs.university.desktop.plist",
    "~/Library/Saved Application State/com.nawaablabs.university.desktop.savedState",
  ]
end
