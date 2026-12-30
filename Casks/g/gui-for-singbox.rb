cask "gui-for-singbox" do
  arch arm: "arm64", intel: "amd64"

  version "1.30.0"
  sha256 arm:   "b2fb6b8d3ba95e467cc8ed34e0599c8f986d0ee8fa935523c1d5f94569997bda",
         intel: "8610de0d419497f462442b78254e1eb48c90d38998a899f11998f419dd20487f"

  url "https://github.com/GUI-for-Cores/GUI.for.SingBox/releases/download/v#{version}/GUI.for.SingBox-darwin-#{arch}.zip"
  name "GUI.for.SingBox"
  desc "SingBox GUI"
  homepage "https://github.com/GUI-for-Cores/GUI.for.SingBox"

  livecheck do
    url :url
    regex(%r{/v?(\d+(?:\.\d+)+)/GUI\.for\.SingBox-darwin-#{arch}\.zip$}i)
    # 上游用 CI 发 `v2.0.0-dev` 这类开发版（tag 带 -dev / -Alpha），且不标
    # prerelease —— `:github_latest` 只看最新 release，会拿到它而正则不匹配，
    # 于是 livecheck 恒 empty（#1740）。改为在全部 release 里挑最近的**正式版**。
    strategy :github_releases do |releases, regex|
      releases.filter_map do |release|
        next if release["draft"] || release["prerelease"]
        next if release["tag_name"].to_s.match?(/-dev|-Alpha/i)

        release["assets"]&.filter_map { |asset| asset["browser_download_url"]&.match(regex)&.[](1) }&.first
      end
    end
  end

  depends_on :macos

  app "GUI.for.SingBox.app"

  zap trash: [
    "~/Library/Preferences/com.wails.GUI.for.SingBox.plist",
    "~/Library/Saved Application State/com.wails.GUI.for.SingBox.savedState",
    "~/Library/WebKit/com.wails.GUI.for.SingBox",
  ]
end
