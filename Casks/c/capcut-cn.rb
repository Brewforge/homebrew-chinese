cask "capcut-cn" do
  version "0_1.2.14"
  sha256 :no_check

  url "https://lf3-package.vlabstatic.com/obj/faceu-packages/installer/jianying_jianyingpro_#{version}_installer.dmg"
  name "剪映专业版"
  desc "全能易用的桌面端剪辑软件，让创作更简单"
  homepage "https://www.capcut.cn/"

  livecheck do
    # 页面只给 Windows 的版本号（当前 0_1.2.57），macOS 安装包是另一条版本线
    # （0_1.2.14 可用、0_1.2.57 是 404），没有可靠的 mac 版本源。
    skip "macOS 安装包与页面上的 Windows 版本号不同步"
  end

  installer script: {
    executable: "jianying-installer.app/Contents/MacOS/jianying-installer",
    args:       ["-q"],
  }

  uninstall quit:       "/Applications/VideoFusion-macOS.app/Contents/MacOS/VideoFusion-macOS",
            login_item: "剪映专业版",
            delete:     "/Applications/剪映专业版.app"

  zap trash: [
    "/Applications/VideoFusion-macOS.app",
    "~/Library/Application Scripts/com.lemon.lvpro",
    "~/Library/Application Scripts/X2JNK7LY8J.lv",
    "~/Library/Application Scripts/X2JNK7LY8J.ve",
    "~/Library/Containers/com.lemon.lvpro",
    "~/Library/Group Containers/X2JNK7LY8J.lv",
    "~/Library/Group Containers/X2JNK7LY8J.ve",
  ]
end
