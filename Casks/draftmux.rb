cask "draftmux" do
  arch arm: "arm64", intel: "x86_64"

  version "0.10.1"
  sha256 arm: "f648f0a14f0a83fc063340e54fda3dde7b15f951a1e863ee8010cdae38932357", intel: "65ab7bc5e7936e9e6389ec8239c77eea1361dc58e768ffc2cfb77122bcdb42f8"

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
