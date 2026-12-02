cask "better-university" do
  version "0.1.0-test.9"

  on_arm do
    sha256 "273fa7f923b7c54aa59f91c0fc47341a2d0f7bcc4479afe29eec7512ebcf30cb"

    url "https://github.com/Nawaab-Labs/university-social-apps/releases/download/desktop-v#{version}/Better-University-#{version}-mac-arm64.dmg",
        verified: "github.com/Nawaab-Labs/university-social-apps/"
  end
  on_intel do
    sha256 "0f8ba7c3e05d59967b8bb0230e450cc60cdb62f6e19d1c9eb28237d115cd2d93"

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
