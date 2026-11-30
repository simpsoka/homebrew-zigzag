cask "zigzag" do
  version "0.1.15"
  sha256 "c317e5435133caba834474d5aeb15ba3d67d2ecef0cb8bddad620b88ec530fc3"

  url "https://github.com/simpsoka/zigzag/releases/download/v#{version}/ZigZag-#{version}.dmg"
  name "ZigZag"
  desc "Machine embroidery editor: SVG to stitches, by hand or by agent"
  homepage "https://github.com/simpsoka/zigzag"

  livecheck do
    url :url
    strategy :github_latest
  end

  # ZigZag updates itself (ZigZag > Check for Updates): brew leaves a
  # newer copy alone unless asked to upgrade it (--greedy).
  auto_updates true
  depends_on :macos

  app "ZigZag.app"

  # The version before the last in-app update, kept to go back to.
  uninstall delete: "#{appdir}/.ZigZag-previous"

  zap trash: "~/Library/Application Support/ZigZag"
end
