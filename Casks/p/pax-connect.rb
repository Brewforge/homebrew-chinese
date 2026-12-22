cask "pax-connect" do
  version "2.1.1"
  sha256 "bd62ab987314e91ac9ae9d6a0443396a24f45c9e1fa19c1e4b650ede5fb74462"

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
