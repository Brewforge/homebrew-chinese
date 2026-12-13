cask "kicad-cn" do
  version "10.0.9"
  sha256 "1d4ee0a26649559b257616255f1efbfbf4094ebd3fe493bb72cf7a5a6a8ec742"

  url "https://mirrors.tuna.tsinghua.edu.cn/kicad/osx/stable/kicad-unified-universal-#{version}.dmg"
  name "KiCad"
  desc "Electronics design automation suite"
  homepage "https://kicad.org/"

  livecheck do
    # 版本读上游 GitLab tag（镜像的 osx/stable 目录跑在境外 runner 上常读不到），
    # 只取稳定 tag，跳过 rc；下载仍走 TUNA 镜像。
    url "https://gitlab.com/api/v4/projects/kicad%2Fcode%2Fkicad/repository/tags?per_page=100"
    strategy :json do |json|
      json.filter_map do |tag|
        name = tag["name"]
        next unless name.match?(/^\d+(?:\.\d+)+$/)
        # `X.99.0` 是开发分支 tag（10.99.0 / 9.99.0 …），不是发布版本。
        next if name.split(".")[1] == "99"

        name
      end
    end
  end

  depends_on :macos

  suite "KiCad"
  binary "KiCad/KiCad.app/Contents/MacOS/dxf2idf"
  binary "KiCad/KiCad.app/Contents/MacOS/idf2vrml"
  binary "KiCad/KiCad.app/Contents/MacOS/idfcyl"
  binary "KiCad/KiCad.app/Contents/MacOS/idfrect"
  binary "KiCad/KiCad.app/Contents/MacOS/kicad-cli"
  artifact "demos", target: "/Library/Application Support/kicad/demos"

  zap trash: [
    "/Library/Application Support/kicad",
    "~/Library/Application Support/kicad",
    "~/Library/Preferences/kicad",
    "~/Library/Preferences/org.kicad-pcb.*",
    "~/Library/Saved Application State/org.kicad-pcb.*",
  ]
end
