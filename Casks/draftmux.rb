cask "draftmux" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.0"
  sha256 arm: "e3f8a58a16cfd7528186f48d98a03ace8003e146b2a65dc1cc6f216160787255", intel: "f2d88b1c469715fdc9e55d4cd82fa5661bf66c4ca6c603e78f5d50345627f6a7"

  url "https://github.com/raine/draftmux/releases/download/v#{version}/Draftmux-#{version}-#{arch}.dmg"
  name "Draftmux"
  desc "Draft GitHub, Slack and email messages with an agent"
  homepage "https://github.com/raine/draftmux"

  # The app replaces itself with new releases.
  auto_updates true

  app "Draftmux.app"
  binary "#{appdir}/Draftmux.app/Contents/MacOS/draftmux"

  zap trash: [
    "~/Library/Caches/fi.zendit.Draftmux",
    "~/Library/Preferences/fi.zendit.Draftmux.plist",
    "~/Library/Saved Application State/fi.zendit.Draftmux.savedState",
  ]
end
