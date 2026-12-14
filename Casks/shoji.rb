cask "shoji" do
  version "1.5.1,16"
  sha256 "f2d60b56d9094170d68bba34e24bb134325ebd36fc85f878c4665da40629a04a"

  url "https://shojimac.com/downloads/Shoji-#{version.csv.first}-#{version.csv[1]}.zip"
  name "Shoji"
  desc "Automatic tiling window manager"
  homepage "https://shojimac.com/"

  livecheck do
    url "https://shojimac.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Shoji.app"

  zap trash: "~/Library/Preferences/com.ankursehrawat.shoji.plist"
end
