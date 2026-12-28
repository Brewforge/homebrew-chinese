cask "pax-connect" do
  version "2.4.0"
  sha256 "79a1f183a548a65254fd9feaab93d0d42eda84295e6cd06a5e89d8fd4ee13c84"

  url "https://github.com/Moore-developers/pax-connect-app/releases/download/v#{version}/PaxConnect-#{version}-arm64.dmg"
  name "Pax Connect"
  desc "Native sing-box proxy client with per-app TUN routing"
  homepage "https://paxproxy.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "PaxConnect.app"

  zap trash: [
    "~/Library/Application Support/Pax Connect",
    "~/Library/Logs/Pax Connect",
  ]
end
