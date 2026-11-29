# Homebrew tap cask (repository github.com/yoanbernabeu/homebrew-tap, file Casks/shooot.rb).
#   brew install yoanbernabeu/tap/shooot
# version and sha256 are updated by scripts/release.sh.
cask "shooot" do
  version "0.1.0"
  sha256 "fce0dc48a89df14a88064968291a9df3e84a852bdfbe432d7ee85c19cb00c82e"

  url "https://github.com/yoanbernabeu/Shooot/releases/download/v#{version}/Shooot-#{version}.zip"
  name "Shooot"
  desc "Screenshot tool for macOS: capture, annotate, redact, share"
  homepage "https://github.com/yoanbernabeu/Shooot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

  app "Shooot.app"

  # No Apple notarization: remove the quarantine attribute set by Homebrew.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Shooot.app"],
                   must_succeed: false
  end

  uninstall quit: "app.shooot.Shooot"

  zap trash: [
    "~/Library/Application Support/Shooot",
    "~/Library/Preferences/app.shooot.Shooot.plist",
  ]
end
