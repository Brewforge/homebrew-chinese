cask "cockpit-tools" do
  arch arm: "aarch64", intel: "x64"

  version "1.5.7"
  sha256 arm:   "8e4c636f47c6c11900eff7611e6aa30b2740fd84c585d424b4b4225edf2e224e",
         intel: "e34fde2fcdb18ad63e1d19472a5fd6a478c9564e2fccba104f735d560390d1dc"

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
