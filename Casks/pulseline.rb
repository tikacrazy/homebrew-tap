cask "pulseline" do
  version "1.0.0"
  sha256 "fcd3899a4d5ea2fab5ab7eee55903ced2ea39efc969da0b03b80f32373c9b345"

  url "https://github.com/tikacrazy/pulseline/releases/download/v#{version}/Pulseline-#{version}.zip"
  name "Pulseline"
  desc "CPU, GPU, RAM, network, disk, battery, and top apps in the menu bar"
  homepage "https://tikacrazy.github.io/pulseline/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Pulseline.app"

  # The app is free and not notarized by Apple, so remove the quarantine flag
  # that would otherwise make macOS refuse to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Pulseline.app"]
  end

  uninstall quit: "io.github.tikacrazy.pulseline"

  zap trash: "~/Library/Preferences/io.github.tikacrazy.pulseline.plist"
end
