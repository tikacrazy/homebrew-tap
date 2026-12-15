cask "shotline" do
  version "1.1.2"
  sha256 "11e9b2f4a7b391e6e8a0ffa3235b5a6f82119f10015511b76ad354fb26861276"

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
