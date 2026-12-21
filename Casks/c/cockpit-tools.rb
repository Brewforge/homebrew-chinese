cask "cockpit-tools" do
  arch arm: "aarch64", intel: "x64"

  version "1.6.5"
  sha256 arm:   "43338e8a979c319449bde58c2582e75f2c5699845d751a06f68fb8fa5f023a85",
         intel: "0170158ef1344e9f96476f828383814747cf6daa944e4c87a0b52973f45b204a"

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
