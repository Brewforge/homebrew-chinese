cask "cockpit-tools" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.9"
  sha256 arm:   "6b15adaab27e874fcd620407757e5789dc9feadbc0a656cc60b066d1a534d349",
         intel: "c98027f0ec9f54c22014f0ba43846084ea0a07706586507f15026a6403594a25"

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
