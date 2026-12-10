cask "typeread" do
  version "0.1.16"
  sha256 "d256db2cc7fbbb0a59b0257d5b721c1473f4fae217da3f4edfe4bb16ab797ba3"

  url "https://github.com/tianyi1580/typeread/releases/download/v#{version}/TypeRead_0.1.16_universal.dmg"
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
