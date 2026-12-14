cask "dualrex" do
  version "0.2.0"
  sha256 "ccf9e316cecbfc6fb41c7427666eb8d6ea14f78c2b3600fb9c1c46a777e08dce"

  url "https://github.com/tjsousa/dualrex/releases/download/v#{version}/DualRex-#{version}.zip"
  name "DualRex"
  desc "Map a game controller to keyboard shortcuts"
  homepage "https://github.com/tjsousa/dualrex"

  livecheck do
    url "https://tjsousa.github.io/dualrex/appcast.xml"
    strategy :sparkle
  end

  depends_on macos: :ventura

  app "DualRex.app"

  uninstall quit: "com.tjsousa.dualrex"

  zap trash: [
    "~/Library/Caches/com.tjsousa.dualrex",
    "~/Library/Preferences/com.tjsousa.dualrex.plist",
    "~/Library/Saved Application State/com.tjsousa.dualrex.savedState",
  ]

  caveats <<~EOS
    DualRex is in beta and not notarized by Apple yet. Open it once; macOS blocks it, so
    click Done. Then in System Settings → Privacy & Security, scroll to Security and click
    "Open Anyway". Allow DualRex under Accessibility. Updates may need Accessibility again.
  EOS
end
