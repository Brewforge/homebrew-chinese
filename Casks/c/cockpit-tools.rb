cask "cockpit-tools" do
  arch arm: "aarch64", intel: "x64"

  version "1.7.1"
  sha256 arm:   "747415f4474fcf59b29309c2e19af2669a3fa9e82ef20ee471128d0a7018105f",
         intel: "6ac0c85126725625611e70b0f14456f0423eced9632f68ddcdf0f57fdaf35ceb"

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
