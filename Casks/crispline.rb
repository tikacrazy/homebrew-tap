cask "crispline" do
  version "1.1.1"
  sha256 "476effb2637a35e6790aafb08419e11482f0c12fafdf6cbffd8a77e903d5c040"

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
