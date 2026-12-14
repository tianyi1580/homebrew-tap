cask "typeread" do
  version "0.1.20"
  sha256 "c2376e9434b14f9b5a82d1adbb43de022d147c1fd7bd0086456e5010636074f2"

  url "https://github.com/tianyi1580/typeread/releases/download/v#{version}/TypeRead_0.1.20_universal.dmg"
  name "TypeRead"
  desc "A minimalist, beautiful typing practice app for readers"
  homepage "https://github.com/tianyi1580/typeread"

  app "TypeRead.app"

  # Bypasses the "damaged" warning by removing the quarantine flag after install
  postflight do
    system_command "xattr", args: ["-rd", "com.apple.quarantine", "#{appdir}/TypeRead.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.tianyima.typeread",
    "~/Library/Caches/com.tianyima.typeread",
    "~/Library/Preferences/com.tianyima.typeread.plist",
  ]
end
