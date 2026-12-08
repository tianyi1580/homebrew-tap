cask "typeread" do
  version "0.1.14"
  sha256 "99ed8d7786551574bbb082b7e3ac6c9553c81296af5a32b2cfb27273ae5cf333"

  url "https://github.com/tianyi1580/typeread/releases/download/v#{version}/TypeRead_0.1.14_universal.dmg"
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
