cask "flowus" do
  arch arm: "arm64", intel: "x64"

  version "1.2.0"
  sha256 :no_check

  url "https://desktopdownload2.flowus.cn/production/mac/flowus-mac-#{arch}.zip",
      user_agent: :fake,
      referer:    "https://flowus.cn/",
      header:     [
        "CLIENT-IP: 115.239.211.92", # 杭州 IP
        "X-Forwarded-For: 115.239.211.92", # 杭州 IP
      ]
  name "flowus"
  desc "类 Notion 和飞书的笔记协作软件"
  homepage "https://flowus.cn/"

  # 上游把桌面客户端下载收进了登录态：所有 desktopdownload*.flowus.cn 的路径都返回
  # 下载页的 SPA 兜底 HTML（14809 字节），`/api/*` 一律 401，页面上的按钮只指向分享页
  # 与浏览器扩展商店；App Store 只有 iOS 版（没有 MacDesktop）。没有公开直链可跟。
  livecheck do
    skip "上游不再提供公开的客户端下载地址"
  end

  disable! date: "2026-12-13", because: "上游已不再提供公开的客户端下载地址"

  depends_on :macos

  app "flowus.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.flowus.app.sfl*",
    "~/Library/Application Support/FlowUs",
    "~/Library/Preferences/com.flowus.app.plist",
    "~/Library/Saved Application State/com.flowus.app.savedState",
  ]
end
