cask "easytier-gui" do
  arch arm: "aarch64", intel: "x64"

  version "2.7.2"
  sha256 arm:   "419d93abb87cf321685a42c4a0bb5379fb63f306ac9e517f7fb6f22a56f30bff",
         intel: "46c56915d45de5b8e35dc6e690875ee6967e78cf2b83259b8702384cc55097a8"

  url "https://github.com/EasyTier/EasyTier/releases/download/v#{version}/easytier-gui_#{version}_#{arch}.dmg"
  name "EasyTier"
  desc "简单、安全、去中心化的内网穿透 VPN 组网方案"
  homepage "https://easytier.cn/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "easytier-gui.app"

  zap trash: [
    "~/Library/Caches/com.kkrainbow.easytier",
    "~/Library/Logs/com.kkrainbow.easytier",
    "~/Library/Saved Application State/com.kkrainbow.easytier.savedState",
    "~/Library/WebKit/com.kkrainbow.easytier",
  ]
end
