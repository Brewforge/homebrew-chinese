cask "linkease" do
  # Upstream publishes one unversioned dmg per architecture and puts no version in
  # the bundle itself (`CFBundleShortVersionString` stays "1.0"), so the only
  # version numbers to read are the ones the site prints: the JSON endpoint reports
  # the Intel build (currently 1.7.4) and the download page the arm64 build
  # (currently 1.7.5). `version` follows the arm64 build.
  version "1.7.5"
  sha256 :no_check

  on_arm do
    url "https://fw.koolcenter.com/binary/LinkEase/Client/LinkEase-arm64.dmg"
  end
  on_intel do
    url "https://fw.koolcenter.com/binary/LinkEase/Client/LinkEase.dmg"
  end

  name "LinkEase"
  desc "一个可以随时随地远程连接个人 文件或设备的私有存储云"
  homepage "https://main.linkease.com/"

  livecheck do
    url "https://www.linkease.com/download/?type=macOS"
    regex(/class="client-version"[^>]*>\s*v?(\d+(?:\.\d)+)/i)
  end

  depends_on :macos

  app "LinkEase.app"

  zap trash: [
    "~/Library/Caches/com.LinkEase.LinkEase",
    "~/Library/Preferences/com.LinkEase.LinkEase.plist",
    "~/Library/Webkit/com.LinkEase.LinkEase",
  ]
end
