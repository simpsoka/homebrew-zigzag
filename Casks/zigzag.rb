cask "zigzag" do
  version "0.1.26"
  sha256 "74f7b89514d7c67e7cab99074a3a5bf152c2e8ea3a7cc0a0b245061cf7b4a79f"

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
