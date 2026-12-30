cask "feeluown" do
  version "5.1.3,26.7.2"
  sha256 "ef71150c06095da0e4fe624f17d404d40b371cc8ff88fa7e83faea9cc60562db"

  url "https://github.com/feeluown/FeelUOwn/releases/download/v#{version.csv.first}/FeelUOwnX-macOS#{version.csv.second}-arm64.zip"
  name "FeelUOwn"
  desc "一个稳定、用户友好以及高度可定制的音乐播放器"
  homepage "https://feeluown.readthedocs.io/"

  livecheck do
    url :url
    regex(%r{v(\d+(?:\.\d+)+(?:a\d+)?)/FeelUOwnX-macOS(\d+(?:\.\d+)+)-arm64\.zip$}i)
    # 上游个别 release 只有 Windows 包（v5.2 的 macOS 构建被 runner 容量取消），
    # 用 :github_releases 跳过没有 macOS 资产的 release，取带 macOS 资产的最大版本。
    strategy :github_releases do |releases, regex|
      releases.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        release["assets"]&.filter_map do |asset|
          match = asset["browser_download_url"]&.match(regex)
          next if match.blank?

          "#{match[1]},#{match[2]}"
        end&.first
      end
    end
  end

  depends_on :macos

  app "FeelUOwnX.app"

  zap trash: "~/Library/Saved Application State/org.feeluown.FeelUOwnX.savedState"
end
