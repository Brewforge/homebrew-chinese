cask "lingquan" do
  arch arm: "-arm64"
  folder = on_arch_conditional intel: "/x64"

  version "1.1.5"
  sha256 :no_check

  url "https://updater-1305474371.cos.ap-guangzhou.myqcloud.com/download#{folder}/%E9%9B%B6%E6%B3%89-#{version}#{arch}.dmg"
  name "零泉"
  desc "零泉可以轻松管理「图片、视频、音频、字体、3D 以及设计类源文件」等，各种文件，让创意工作更加简单，高效"
  homepage "https://lingquan.cool/"

  livecheck do
    # 该站点对 curl 默认 UA 偶发拒绝，回退到浏览器 UA 会触发弃用告警，
    # 而 CI 设置了 HOMEBREW_DEVELOPER=1，告警即致命错误。显式指定以避免回退。
    url "https://help.lingquan.cool/blog/", user_agent: :browser
    regex(/\d{4}-\d{2}-\d{2} v(\d+(\.\d+){2})/i)
  end

  depends_on :macos

  app "零泉.app"

  zap trash: [
    "~/Library/Application Support/lingquan",
    "~/Library/Preferences/com.musk.lingquan.plist",
    "~/Library/Saved Application State/com.musk.lingquan.savedState",
  ]
end
