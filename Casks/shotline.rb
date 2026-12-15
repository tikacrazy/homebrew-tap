cask "shotline" do
  version "1.0.1"
  sha256 "1a18e69c83899d27ecff148164859b15179e538711a1c109450dd68eea2ba52b"

  url "https://github.com/tikacrazy/shotline/releases/download/v#{version}/Shotline-#{version}.zip"
  name "Shotline"
  desc "Screenshots with annotations and text recognition"
  homepage "https://github.com/tikacrazy/shotline"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Shotline.app"

  # The app is free and not notarized by Apple, so remove the quarantine flag
  # that would otherwise make macOS refuse to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Shotline.app"]
  end

  uninstall quit: "io.github.tikacrazy.shotline"

  zap trash: [
    "~/Library/Preferences/io.github.tikacrazy.shotline.plist",
  ]
end
