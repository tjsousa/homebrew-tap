cask "dualrex" do
  version "0.3.1"
  sha256 "5e23113e59ca3446109b8e98b7d66a00ec52f38098ce2164bce04153cf509a4c"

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
