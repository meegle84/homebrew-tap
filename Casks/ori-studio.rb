cask "ori-studio" do
  arch arm: "aarch64", intel: "x64"

  version "0.13.0"
  sha256 arm:   "461c3ed92c25c025fd15e3a2ce339a1c534c0438490e3075988cee7d341e6c4c",
         intel: "700abf0c61a33b664353dcd24ab6f139c32e8e106d66905bac282bfab0018a49"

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
