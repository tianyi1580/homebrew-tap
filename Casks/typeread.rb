cask "typeread" do
  version "0.1.19"
  sha256 "04bb31c2ce05c7c11e12700791cab1a02b4d63b2734567df1d3d732e6068a3f6"

  url "https://github.com/tianyi1580/typeread/releases/download/v#{version}/TypeRead_0.1.19_universal.dmg"
  name "TypeRead"
  desc "A minimalist, beautiful typing practice app for readers"
  homepage "https://github.com/tianyi1580/typeread"

  app "TypeRead.app"

  zap trash: [
    "~/Library/Application Support/com.tianyima.typeread",
    "~/Library/Caches/com.tianyima.typeread",
    "~/Library/Preferences/com.tianyima.typeread.plist",
  ]
end
