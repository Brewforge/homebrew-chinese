cask "cockpit-tools" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.10"
  sha256 arm:   "157b3035b8e43b467fbeda34e0f80e92f67ee1251d3c0bc1f730d7172d9b49ca",
         intel: "28ace83038f59667018341e149ed1e989704fd255317ebba82fe7884adca935b"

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
