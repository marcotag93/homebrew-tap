cask "tractedit" do
  version "3.8.0"
  sha256 "0fcdfdca84e5a805684ba7c958ecc24e39928da37590483d3d8b5f6240179bdb"

  url "https://github.com/marcotag93/TractEdit/releases/download/v#{version}/TractEdit-#{version}-macos-arm64.dmg"
  name "TractEdit"
  desc "Interactive virtual dissection of diffusion MRI tractography"
  homepage "https://tractedit.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "TractEdit.app"
  binary "#{appdir}/TractEdit.app/Contents/MacOS/TractEdit", target: "tractedit"

  zap trash: [
    "~/Library/Caches/TractEdit",
    "~/Library/Preferences/com.tractedit.app.plist",
    "~/Library/Preferences/com.tractedit.TractEdit.plist",
    "~/Library/Saved Application State/com.tractedit.app.savedState",
  ]

  caveats <<~EOS
    TractEdit is not notarized with an Apple Developer ID.
    On first launch, open System Settings -> Privacy & Security -> Open Anyway,
    or remove the quarantine attribute manually:
      xattr -dr com.apple.quarantine "#{appdir}/TractEdit.app"
  EOS
end
