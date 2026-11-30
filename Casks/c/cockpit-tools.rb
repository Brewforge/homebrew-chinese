cask "cockpit-tools" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.5"
  sha256 arm:   "a1cc42748d7a7a830fcdecc62813732a92d2d0f815e8826fbd2c6f2a34930877",
         intel: "15521daa5207528e10dbf585b34fdbf585abc71001bfed173945d9e59467836d"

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
