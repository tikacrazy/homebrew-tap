cask "fanline" do
  version "1.0.2"
  sha256 "e5988f5805b89221da22414bbd8159988c91393ab19a94a4ac602ba23de418c2"

  url "https://github.com/tikacrazy/fanline/releases/download/v#{version}/Fanline-#{version}.zip"
  name "Fanline"
  desc "Temperatures and fan control in your Mac menu bar"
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

  uninstall quit:      "io.github.tikacrazy.fanline",
            launchctl: "io.github.tikacrazy.fanline.helper",
            delete:    [
              "/Library/PrivilegedHelperTools/io.github.tikacrazy.fanline.helper",
              "/Library/LaunchDaemons/io.github.tikacrazy.fanline.helper.plist",
            ]

  zap trash: [
    "~/Library/Preferences/io.github.tikacrazy.fanline.plist",
  ]
end
