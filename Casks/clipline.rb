cask "clipline" do
  version "1.0.0"
  sha256 "5dcda681def9b725395ba7c08f7847a6e42ccc3d32104d18958b20f8f01f1cdd"

  url "https://github.com/tikacrazy/clipline/releases/download/v#{version}/Clipline-#{version}.zip"
  name "Clipline"
  desc "Clipboard history in the menu bar"
  homepage "https://github.com/tikacrazy/clipline"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Clipline.app"

  # The app is free and not notarized by Apple, so remove the quarantine flag
  # that would otherwise make macOS refuse to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Clipline.app"]
  end

  uninstall quit: "io.github.tikacrazy.clipline"

  zap trash: [
    "~/Library/Application Support/Clipline",
    "~/Library/Preferences/io.github.tikacrazy.clipline.plist",
  ]
end
