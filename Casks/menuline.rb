cask "menuline" do
  version "1.1.3"
  sha256 "e2a5daa000e22efcf8bb87927f8ccb20de29b5eff4a50aaa26228d507020de4e"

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
