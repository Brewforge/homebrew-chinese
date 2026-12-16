cask "cockpit-tools" do
  arch arm: "aarch64", intel: "x64"

  version "1.6.2"
  sha256 arm:   "f775c65e06876d727d2c6607b1b0057b13c7cfea938228422c48e86b7c09bb52",
         intel: "31b1de519435e4b1cb343b69b6361f2381082f9cc551fc7c4f99ec41c5a7baf4"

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
