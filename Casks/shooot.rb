# Homebrew tap cask (repository github.com/yoanbernabeu/homebrew-tap, file Casks/shooot.rb).
#   brew install yoanbernabeu/tap/shooot
# version and sha256 are updated by scripts/release.sh.
cask "shooot" do
  version "0.3.0"
  sha256 "22b5155d5c65deb87c2dd803b10467ebee66c553c3b1b89e43f5f7aa9208dcc3"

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
