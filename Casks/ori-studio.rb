cask "ori-studio" do
  arch arm: "aarch64", intel: "x64"

  version "0.12.2"
  sha256 arm:   "2759f752756b142271225c079ac68482f75d47608241ccc265e9c173b41c5877",
         intel: "bb42e603d33fc8f5418dbb2cdefaae611ed8647467e784e4362d9317647d8d0e"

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
