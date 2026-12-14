cask "taskline" do
  version "1.1.0"
  sha256 "f905dc3edacd3d34cc5594918ccf068121aa91864045251bb9080897986a0ebb"

  url "https://github.com/tikacrazy/taskline/releases/download/v#{version}/Taskline-#{version}.zip"
  name "Taskline"
  desc "Windows-style taskbar"
  homepage "https://github.com/tikacrazy/taskline"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "Taskline.app"

  # The app is free and not notarized by Apple, so remove the quarantine flag
  # that would otherwise make macOS refuse to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Taskline.app"]
  end

  uninstall quit: "io.github.tikacrazy.taskline"

  zap trash: [
    "~/Library/Logs/Taskline.log",
    "~/Library/Preferences/io.github.tikacrazy.taskline.plist",
  ]
end
