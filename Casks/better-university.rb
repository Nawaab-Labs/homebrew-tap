cask "better-university" do
  version "0.1.0-test.11"

  on_arm do
    sha256 "8a4576522bd2779588ad095fb11981feaa731d4bee3bd6e9ed454956a1ac588d"

    url "https://github.com/Nawaab-Labs/university-social-apps/releases/download/desktop-v#{version}/Better-University-#{version}-mac-arm64.dmg",
        verified: "github.com/Nawaab-Labs/university-social-apps/"
  end
  on_intel do
    sha256 "63e171986efb03ba88635ebcc3db45723b62e9222b9e4c234b9b3b2789ae0bf1"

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
