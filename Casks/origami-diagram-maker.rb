cask "origami-diagram-maker" do
  version "1.5.0"
  sha256 "2939032ba3305c9d18ca6c147caf67170ee1b84b5340b085557fe4ac978c46cd"

  url "https://github.com/origamidiagrammaker/origamidiagrammaker.github.io/releases/download/v#{version}/OrigamiDiagramMaker-osx-arm64-Portable.zip"
  name "Origami Diagram Maker"
  desc "Step-by-step origami diagrams from crease patterns"
  homepage "https://origamidiagrammaker.github.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Origami Diagram Maker.app"

  zap trash: [
    "~/Library/Application Support/Origami Diagram Maker",
    "~/Library/Caches/Origami Diagram Maker",
  ]
end
