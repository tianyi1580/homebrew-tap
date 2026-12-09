cask "typeread" do
  version "0.1.15"
  sha256 "10df17839b18f5ed8d7b865200eae9f1c05c6cb05329884b42a4dea7597fc112"

  url "https://github.com/tianyi1580/typeread/releases/download/v#{version}/TypeRead_0.1.15_universal.dmg"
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
