cask "menuline" do
  version "1.1.1"
  sha256 "5fd37cfd86a3d046111cae2494548fc6ac9a57a2ea676f70ad4bc08cf69949a6"

  url "https://github.com/tikacrazy/menuline/releases/download/v#{version}/Menuline-#{version}.zip"
  name "Menuline"
  desc "Hide menu bar icons you don't need"
  homepage "https://github.com/tikacrazy/menuline"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Menuline.app"

  # The app is free and not notarized by Apple, so remove the quarantine flag
  # that would otherwise make macOS refuse to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Menuline.app"]
  end

  uninstall quit: "io.github.tikacrazy.menuline"

  zap trash: [
    "~/Library/Preferences/io.github.tikacrazy.menuline.plist",
  ]
end
