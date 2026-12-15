cask "clipline" do
  version "1.0.1"
  sha256 "4f9d09fe10c0a7fd736c958bdc4aef6d24f69a813310f240e9a9a0becac2da1a"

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
