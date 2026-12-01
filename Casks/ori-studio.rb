cask "ori-studio" do
  arch arm: "aarch64", intel: "x64"

  version "0.11.0"
  sha256 arm:   "8199a34e45c255e91f2a62fa5b39b4fd8875a109c0ace0f61ba32c6062738e64",
         intel: "722a65713d8e3c2b3c5f5b0e2aa07027e1457d96c3d4ead7496cd3b4aeeb7808"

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

  app "Wrong Name.app"

  zap trash: [
    "~/Library/Application Support/com.zacharymarion.oristudio",
    "~/Library/Caches/com.zacharymarion.oristudio",
    "~/Library/Preferences/com.zacharymarion.oristudio.plist",
    "~/Library/Saved Application State/com.zacharymarion.oristudio.savedState",
    "~/Library/WebKit/com.zacharymarion.oristudio",
  ]
end
