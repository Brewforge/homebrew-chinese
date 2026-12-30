cask "cockpit-tools" do
  arch arm: "aarch64", intel: "x64"

  version "1.7.2"
  sha256 arm:   "77535868159fe9bf2ea11028413b5284f0b2aaa8a4172611d5edde03971e4754",
         intel: "d560a8a380558550206a85f7bcdcf6726ba9d2705168102a9d1ef49ae0731fee"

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
