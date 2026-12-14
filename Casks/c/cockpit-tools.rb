cask "cockpit-tools" do
  arch arm: "aarch64", intel: "x64"

  version "1.6.1"
  sha256 arm:   "cce5665d47bb3d8f6a0efbf0b81e15705643b6829286d8634741bde59364d715",
         intel: "28e2af96bc03a41caf948cf6027c73861432a90c2d8294b57094aba125581c82"

  url "https://github.com/jlcodes99/cockpit-tools/releases/download/v#{version}/Cockpit.Tools_#{version}_#{arch}.dmg"
  name "Cockpit Tools"
  desc "通用 AI IDE 账号管理工具"
  homepage "https://github.com/jlcodes99/cockpit-tools"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Cockpit Tools.app"

  preflight_steps do
    run "xattr", args: ["-cr", "{{staged_path}}/Cockpit Tools.app"]
  end

  zap trash: [
    "~/Library/Application Support/cockpit-tools",
    "~/Library/WebKit/com.jlcodes.cockpit-tools",
  ]
end
