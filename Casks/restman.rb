cask "restman" do
  version "0.1.2"
  sha256 "2ded95281f2b4ff58b9b23331cb4aeeb9d3b45f75c1c79aefb8b6b6436a26975"

  url "https://github.com/prasenjit-net/restman/releases/download/v#{version}/Restman-v#{version}-macos-ARM64.dmg"
  name "Restman"
  desc "Native API client for Postman collections"
  homepage "https://github.com/prasenjit-net/restman"

  depends_on arch: :arm64

  app "Restman.app"

  # Published builds are not signed or notarized.
  postflight do
    system_command "/usr/bin/xattr",
         args: ["-dr", "com.apple.quarantine", "#{appdir}/Restman.app"],
         must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Restman",
    "~/Library/Caches/Restman",
  ]
end
