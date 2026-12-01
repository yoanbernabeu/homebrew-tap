# Homebrew tap cask (repository github.com/yoanbernabeu/homebrew-tap, file Casks/shooot.rb).
#   brew install yoanbernabeu/tap/shooot
# version and sha256 are updated by scripts/release.sh.
cask "shooot" do
  version "0.4.0"
  sha256 "912ca66107cb325c7412ca36329c3537d2d4b2ce8755da7a463d135a026f8063"

  url "https://github.com/yoanbernabeu/Shooot/releases/download/v#{version}/Shooot-#{version}.zip"
  name "Shooot"
  desc "Screenshot tool: capture, annotate, redact, share"
  homepage "https://github.com/yoanbernabeu/Shooot"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe

  app "Shooot.app"

  # No Apple notarization: remove the quarantine attribute set by Homebrew.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Shooot.app"],
        must_succeed: false
  end

  uninstall quit: "app.shooot.Shooot"

  zap trash: [
    "~/Library/Application Support/Shooot",
    "~/Library/Preferences/app.shooot.Shooot.plist",
  ]
end
