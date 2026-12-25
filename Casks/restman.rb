cask "restman" do
  version "0.1.1"
  sha256 "c380531d8c6f7144a83e06b1d3faeac8f208f07efa6c9dcd77ec481cc7f906bb"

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
