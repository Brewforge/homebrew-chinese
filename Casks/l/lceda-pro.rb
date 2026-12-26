cask "lceda-pro" do
  version "4.1.140"
  sha256 "a23ebd6262741c76c4459f951f00512cc01d3d5a5d002cf3b56f3c87c6ec85c3"

  url "https://image.lceda.cn/files/lceda-pro-mac-arm64-#{version}.zip"
  name "LCEDA-Pro"
  desc "高效的国产 PCB 设计工具，永久免费"
  homepage "https://lceda.cn/"

  livecheck do
    # lceda.cn 整站对 GitHub runner 返回 403（华为 WAF 拦 IP）：page 与 /files 都试过。
    # easyeda.com 是同一产品的国际站，下载页列出同一个版本号。
    url "https://easyeda.com/page/download"
    regex(/easyeda-pro-mac-arm64-(\d+(?:\.\d+)+)\.zip/i)
  end

  depends_on macos: :ventura
  container nested: "嘉立创EDA(专业版).dmg"

  app "嘉立创EDA(专业版).app"

  zap trash: [
    "~/Library/Application Support/JLCEDA Pro",
    "~/Library/Preferences/cn.lceda.pro.plist",
    "~/Library/Saved Application State/cn.lceda.pro.savedState",
  ]
end
