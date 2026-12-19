cask "cockpit-tools" do
  arch arm: "aarch64", intel: "x64"

  version "1.6.3"
  sha256 arm:   "0686706a0eda9f89e988c7fd54ed35dc7a155edab4863c6fe936a4e008bded6e",
         intel: "45613716cd41f853c960633658253fb3b051b8270ad15cc5e99402b41a304b83"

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
