cask "cajviewer" do
  arch arm: "arm64", intel: "x86_64"

  on_arm do
    version "9.5.0,25014"
    sha256 "c2024ac446d760d4e3cd4a81753b6e46b8cfc48dc9ebce2376cb0e1ada5e1974"
  end
  on_intel do
    version "9.5.0,24366"
    sha256 "b832a16631ac11a9f66d62f6b9e8eed83d355e9edec1d7b011b41732f2e5a03b"
  end

  url "https://download.cnki.net/cajPackage/CAJMACPackage/CAJViewer_#{version.csv.first}.#{version.csv.second}_#{arch}.dmg",
      user_agent: :fake,
      referer:    "https://cajviewer.cnki.net/",
      header:     [
        "CLIENT-IP: 115.239.211.92", # 杭州 IP
        "X-Forwarded-For: 115.239.211.92", # 杭州 IP
      ]
  name "CAJViewer"
  desc "专业文献阅读器"
  homepage "https://cajviewer.cnki.net/"

  # 站点由腾讯 EdgeOne 分发：境内解析到国内节点（证书 *.cnki.net 有效），
  # 境外解析到 oversea 节点，其证书与 cajviewer.cnki.net 不匹配（浏览器报
  # ERR_CERT_COMMON_NAME_INVALID，Homebrew 报 curl: (60)），改走 http 则
  # 直接 418。GitHub Actions 在境外，既取不到页面也下不到安装包，自动升版
  # 无法实现，改为人工跟进（#1611）。
  livecheck do
    skip "境外节点证书不匹配，仅国内可访问"
  end

  depends_on :macos

  app "CAJViewer.app"

  preflight_steps do
    run "xattr", args: ["-cr", "{{staged_path}}/CAJViewer.app"]
  end

  zap trash: [
    "~/Documents/TTKN",
    "~/Library/Application Support/TTKN",
    "~/Library/Preferences/com.ttkn.CAJViewer.plist",
    "~/Library/Preferences/net.cnki.CAJViewer.plist",
  ]
end
