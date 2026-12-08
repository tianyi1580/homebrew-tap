cask "typeread" do
  version "0.1.13"
  sha256 "4f05f5120a9262b7b2638e65ae4bc1494713451f02a87f22b3e12dc66e31328a"

  url "https://github.com/tianyi1580/typeread/releases/download/v#{version}/TypeRead_0.1.13_universal.dmg"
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
