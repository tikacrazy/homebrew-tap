cask "crispline" do
  version "1.1.2"
  sha256 "8f6966297fb96305eb606c1a20b50bc4efccb28c89759ebfe5f0921e3ba4f722"

  url "https://github.com/tikacrazy/crispline/releases/download/v#{version}/Crispline-#{version}.zip"
  name "Crispline"
  desc "HiDPI and brightness control for external displays"
  homepage "https://github.com/tikacrazy/crispline"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Crispline.app"

  # The app is free and not notarized by Apple, so remove the quarantine flag
  # that would otherwise make macOS refuse to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Crispline.app"]
  end

  uninstall quit: "io.github.tikacrazy.crispline"

  zap trash: [
    "~/Library/Preferences/io.github.tikacrazy.crispline.plist",
  ]
end
