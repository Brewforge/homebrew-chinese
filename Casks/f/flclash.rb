cask "flclash" do
  arch arm: "arm64", intel: "amd64"

  version "0.9.6"
  sha256 arm:   "ca57f25f2f24f5c5a1891951204a7ab1b41c4676b831ddeda8e8d27f0aa1a899",
         intel: "f7bd5b07b863c750656603ec85830f3a8d0389a779de2c5bdbaf4152b3cce408"

  url "https://github.com/chen08209/FlClash/releases/download/v#{version}/FlClash-#{version}-macos-#{arch}.dmg"
  name "FlClash"
  desc "Multi-platform proxy client based on ClashMeta"
  homepage "https://github.com/chen08209/FlClash"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "FlClash.app"

  preflight_steps do
    run "xattr", args: ["-cr", "{{staged_path}}/FlClash.app"]
  end

  zap trash: [
    "/private/var/folders/py/n14256yd5r5ddms88x9bvsv40000gn/C/com.clash.follow",
    "~/Library/Application Support/com.clash.follow",
    "~/Library/Preferences/com.clash.follow.plist",
    "~/Library/Saved Application State/com.clash.follow.savedState",
  ]
end
