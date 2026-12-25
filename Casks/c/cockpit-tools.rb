cask "cockpit-tools" do
  arch arm: "aarch64", intel: "x64"

  version "1.6.8"
  sha256 arm:   "05493a5ff7373190f95a9082b8d3d49653105400a05a0bf2a0e8a23a05f9edc8",
         intel: "2bf5580ac350a6fc4b3fd2db5b895d9d9bf468833fa88ad5fc5876dda995137f"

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
