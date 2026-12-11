cask "zigzag" do
  version "0.1.21"
  sha256 "d868f74b71b2e49424c4337e9be7c3b8287eafe7e90527b61aabcd91da73756d"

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
