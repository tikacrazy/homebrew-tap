cask "fanline" do
  version "1.0.3"
  sha256 "3a804bfa35dc85814c71f80f0bb5ea7d0f1a87afd5fad7e9f663040d5d94ce4c"

  url "https://github.com/tikacrazy/fanline/releases/download/v#{version}/Fanline-#{version}.zip"
  name "Fanline"
  desc "Temperatures and fan control in the menu bar"
  homepage "https://github.com/tikacrazy/fanline"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Fanline.app"

  # The app is free and not notarized by Apple, so remove the quarantine flag
  # that would otherwise make macOS refuse to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Fanline.app"]
  end

  uninstall launchctl: "io.github.tikacrazy.fanline.helper",
            quit:      "io.github.tikacrazy.fanline",
            delete:    [
              "/Library/LaunchDaemons/io.github.tikacrazy.fanline.helper.plist",
              "/Library/PrivilegedHelperTools/io.github.tikacrazy.fanline.helper",
            ]

  zap trash: "~/Library/Preferences/io.github.tikacrazy.fanline.plist"
end
