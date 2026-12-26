cask "cockpit-tools" do
  arch arm: "aarch64", intel: "x64"

  version "1.6.9"
  sha256 arm:   "6941cb080dcdd804966e672817f3b508e316a75a3e00fc6d851c63f93848a5aa",
         intel: "7fd71106031125046bba253194c56f07c45323f9af6feb2d79d89371f98a1a9e"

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
