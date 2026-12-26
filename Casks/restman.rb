cask "restman" do
  version "0.2.0"
  sha256 "15d8bedb96045b0663995fbc64d6dc8dd74c62ad0424c16d6ea08ebed56d47c6"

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
