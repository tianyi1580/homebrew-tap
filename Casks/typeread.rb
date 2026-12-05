cask "typeread" do
  version "0.1.12"
  sha256 "ee57a649e59ac7869acac173f1e704a81f2269841f9dd7da20c11e5e245dc5c3"
  url "https://github.com/tianyi1580/typeread/releases/download/v#{version}/TypeRead_0.1.12_aarch64.dmg"
  name "TypeRead"
  desc "A minimalist, beautiful typing practice app for readers"
  homepage "https://github.com/tianyi1580/typeread"
  app "TypeRead.app"
  postflight do
    system_command "xattr", args: ["-rd", "com.apple.quarantine", "#{appdir}/TypeRead.app"]
  end
end
