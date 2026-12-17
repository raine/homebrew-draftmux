cask "draftmux" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.2"
  sha256 arm: "abd65f7acf49d4394fff574559bbdcbb3f53e6ee56b8eabaa1193a0e45179efa", intel: "eddfe986f51940dcab6ef8db4731398f4ef3e551d48ad459e9398617742dfb06"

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
