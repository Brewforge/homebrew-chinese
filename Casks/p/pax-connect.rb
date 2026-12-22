cask "pax-connect" do
  version "2.1.2"
  sha256 "f004ba619082f86bf5aedc8679e3a0b89c214018dc1f98e1f26d0e17edfbc9c6"

  url "https://github.com/Moore-developers/pax-connect-app/releases/download/v#{version}/PaxConnect-#{version}-arm64.dmg",
      verified: "github.com/Moore-developers/pax-connect-app/"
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
