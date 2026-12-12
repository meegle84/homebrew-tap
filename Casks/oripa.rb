cask "oripa" do
  version "1.81"
  sha256 "87681460285b305a460b483fc14eacd5022b017f5654bc0888e54b5ae95b9751"

  url "https://github.com/oripa/oripa/releases/download/v#{version}_release/oripa-#{version}.dmg"
  name "ORIPA"
  desc "Origami crease pattern editor that computes the folded shape"
  homepage "https://github.com/oripa/oripa"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)_release$/i)
    strategy :github_latest
  end

  depends_on :macos

  app "oripa.app", target: "ORIPA.app"

  zap trash: "~/Library/Application Support/oripa"
end
