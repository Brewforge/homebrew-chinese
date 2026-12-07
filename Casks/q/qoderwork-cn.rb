cask "qoderwork-cn" do
  arch arm: "arm64", intel: "x64"

  version "0.9.18"
  sha256 :no_check

  url "https://static.qoder.com.cn/qoder-work-cn/releases/latest/QoderWorkCN-#{arch}.dmg"
  name "Qoder"
  desc "AI 驱动的智能编程平台"
  homepage "https://qoder.com.cn/qoderwork"

  livecheck do
    # 同系列的 qoder-cn 也用 electron-builder 的清单；这里读的是 QoderWork 自己的。
    url "https://static.qoder.com.cn/qoder-work-cn/releases/latest-mac.yml"
    strategy :electron_builder
  end

  depends_on :macos

  app "QoderWork CN.app"

  zap trash: [
    "/Applications/QoderWork CN.app",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.qoder.work.cn.sfl*",
    "~/Library/Application Support/QoderWork CN",
    "~/Library/Logs/QoderWork CN",
    "~/Library/Preferences/com.qoder.work.cn.plist",
  ]
end
