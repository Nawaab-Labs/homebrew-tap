cask "better-university" do
  version "0.1.0-test.8"

  on_arm do
    sha256 "6c46566787219da7e0d681c2c5533e78c149ac5472c7b8144b7fd23511905820"

    url "https://github.com/Nawaab-Labs/university-social-apps/releases/download/desktop-v#{version}/Better-University-#{version}-mac-arm64.dmg",
        verified: "github.com/Nawaab-Labs/university-social-apps/"
  end
  on_intel do
    sha256 "a2dfb2ca43329499a3572080f4131814422b86d992cb8c0313325df5495ea52b"

    url "https://github.com/Nawaab-Labs/university-social-apps/releases/download/desktop-v#{version}/Better-University-#{version}-mac-x64.dmg",
        verified: "github.com/Nawaab-Labs/university-social-apps/"
  end

  name "Better University"
  desc "Menu bar app that reads your college portal records on your own computer"
  homepage "https://github.com/Nawaab-Labs/university-social-apps"

  depends_on macos: ">= :ventura"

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
