cask "ori-studio" do
  arch arm: "aarch64", intel: "x64"

  version "0.14.0"
  sha256 arm:   "8ab8544b3cd3e25b9e4ed583d68b5d6c679a28d5708de710f08a237223b99019",
         intel: "88a52fa5aabd837c2340ed07532ff3dcce958bb8e4663c382e9108b17642f98d"

  url "https://github.com/zacharyfmarion/ori-studio/releases/download/v#{version}/Ori.Studio_#{version}_#{arch}.dmg"
  name "Ori Studio"
  desc "Origami design and crease pattern validation tool"
  homepage "https://oristudio.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Ori Studio.app"

  zap trash: [
    "~/Library/Application Support/com.zacharymarion.oristudio",
    "~/Library/Caches/com.zacharymarion.oristudio",
    "~/Library/Preferences/com.zacharymarion.oristudio.plist",
    "~/Library/Saved Application State/com.zacharymarion.oristudio.savedState",
    "~/Library/WebKit/com.zacharymarion.oristudio",
  ]
end
