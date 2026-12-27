cask "pax-connect" do
  version "2.3.0"
  sha256 "8b41e44e500eadf9511134c7f6cd512894e20bf8aa6acc58d2449b395c103fc0"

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
