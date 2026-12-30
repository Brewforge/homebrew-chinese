cask "inkscape-cn" do
  arch arm: "_arm64", intel: on_system_conditional(macos: "_x86_64")
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "1.4.4"
  sha256 arm:          "eacca94ab01e59467cdd5452a2867c3734450f9a4cfb3346956cc9b07f34f3f1",
         intel:        "17ff9f49b60115237cad9b60605950e26b11b04600e726a4513224aa373aee11",
         x86_64_linux: "d217fe05c92faaed5c3af46856b6299c98933dc722819cb5bc2ca052c5522166"

  on_macos do
    app "Inkscape.app"
    command_wrapper "inkscape", executable: "#{appdir}/Inkscape.app/Contents/MacOS/inkscape"

    zap trash: [
      "~/.config/inkscape",
      "~/Library/Application Support/Inkscape",
      "~/Library/Application Support/org.inkscape.Inkscape",
      "~/Library/Caches/org.inkscape.Inkscape*",
      "~/Library/Preferences/org.inkscape.Inkscape.plist",
      "~/Library/Saved Application State/org.inkscape.Inkscape.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "Inkscape-#{version.csv.first}.AppImage", target: "Inkscape.AppImage"
  end

  # The mirror keeps the upstream file name and directory layout.
  release_version = version.csv.second || version.csv.first
  url "https://mirror.nju.edu.cn/inkscape/Inkscape-#{release_version}#{arch}.#{url_end}"
  name "Inkscape"
  desc "Vector graphics editor"
  homepage "https://inkscape.org/"

  livecheck do
    # inkscape.org 对 GitHub runner 返回 403，改读下载同源的镜像目录列表。
    # 列表里混着历史快照名（如 Inkscape-1.4.028868_arm64.dmg），每段限 1–2 位
    # 数字把它排除，否则版本比较会把它当成比 1.4.4 更新。
    url "https://mirror.nju.edu.cn/inkscape/"
    regex(/Inkscape-(\d{1,2}(?:\.\d{1,2}){2})#{arch}\.#{url_end}/i)
    strategy :page_match
  end
end
