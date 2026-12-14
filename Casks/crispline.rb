cask "crispline" do
  version "1.0.0"
  sha256 "620578c8816a4d3253bf8de41486370b61c596d1fdd6e592e2cb863184300399"

  url "https://github.com/tikacrazy/crispline/releases/download/v#{version}/Crispline-#{version}.zip"
  name "Crispline"
  desc "HiDPI for external displays"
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
