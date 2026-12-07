cask "i4tools" do
  version "9.12.019"
  sha256 :no_check

  url "https://url.i4.cn/FFRBr2aa"
  name "i4Tools"
  name "爱思助手"
  desc "Mobile device management software"
  homepage "https://i4.cn/"

  livecheck do
    # 短链 302 到 d-updater 上带版本号的文件名，所以读 Location 头即可。
    url "https://url.i4.cn/FFRBr2aa"
    regex(/i4Tools_v?(\d+(?:[._]\d+)+)_arm64\.dmg/i)
    strategy :header_match
  end

  # url 是 i4.cn 的短链，302 到 d-updater.i4.cn 上的
  # i4Tools_v9.12.019_arm64.dmg（只有 arm64 构建，dmg 内的
  # Distribution 也是 hostArchitectures="arm64"）。
  depends_on arch: :arm64
  depends_on :macos

  # 没有 arch stanza 时插值 `#{arch}` 是空串，会拼成 i4tools.pkg 并报
  # 「Could not find PKG source file」，所以直接写 dmg 里的文件名。
  pkg "i4tools_arm64.pkg"

  uninstall quit:    "cn.i4tools.mac",
            pkgutil: "cn.i4tools.mac"

  zap trash: [
    "~/Library/Application Support/i4Airplayer/",
    "~/Library/Application Support/i4Tools/",
    "~/Library/Preferences/cn.i4tools.mac.plist",
    "~/Library/Preferences/org.example.i4AirPlayer.plist",
    "~/Library/Saved Application State/org.example.i4AirPlayer.savedState",
  ]
end
