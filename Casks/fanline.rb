cask "fanline" do
  version "1.0.0"
  sha256 "99c4069e5b9ff502d0f34ac45997142780bfff3ccc6353950ab4bdf49d593ccc"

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
