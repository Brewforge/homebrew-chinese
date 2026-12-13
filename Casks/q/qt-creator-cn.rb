cask "qt-creator-cn" do
  version "21.0.0"
  sha256 "b049a1d5bb92c7728fad412979be48d14f4142ed57fa71ca2d1444015e598cb7"

  url "https://mirrors.ustc.edu.cn/qtproject/official_releases/qtcreator/latest/qt-creator-opensource-mac-universal-#{version}.dmg"
  name "Qt Creator"
  desc "IDE for application development"
  homepage "https://qt.io/developers/"

  livecheck do
    # 版本读 Qt 官方 `latest/`（301 跟随重定向后就是最新版本目录），下载仍走 USTC 镜像。
    url "https://download.qt.io/official_releases/qtcreator/latest/"
    regex(/qt-creator-opensource-mac-universal[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  conflicts_with cask: "qt-creator"
  depends_on macos: :sonoma

  app "Qt Creator.app"

  zap trash: [
    "~/Library/Preferences/com.qtproject.QtCreator.plist",
    "~/Library/Preferences/org.qt-project.qtcreator.plist",
    "~/Library/Saved Application State/org.qt-project.qtcreator.savedState",
  ]
end
