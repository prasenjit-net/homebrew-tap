cask "restman" do
  version "0.3.0"
  sha256 "57cf350c4bea859a9f267401eef621bfbaa6d2b8b2cd4c619a77b73f5cd13e9b"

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
