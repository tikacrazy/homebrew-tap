cask "taskline" do
  version "1.3.0"
  sha256 "4159ba58d2beeb2af369f7c8140feb424dba1f4fc31094ba066c77405f5d6d17"

  url "https://github.com/tikacrazy/taskline/releases/download/v#{version}/Taskline-#{version}.zip"
  name "Taskline"
  desc "Windows-style taskbar"
  homepage "https://github.com/tikacrazy/taskline"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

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
