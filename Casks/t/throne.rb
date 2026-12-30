cask "throne" do
  arch arm: "arm64", intel: "amd64"

  version "1.5.0"
  sha256 arm:   "cb70e794fd964ab70341e1ce6eada8f7e4abc0af5f4bd30188892b6555a8c0cb",
         intel: "ca28db1ba57afa78d2ad9a15548b1388536132ccbf3905c11e3259294daf2f27"

  url "https://github.com/throneproj/Throne/releases/download/#{version}/Throne-#{version}-macos-#{arch}.zip"
  name "Throne"
  desc "Cross-platform GUI proxy utility"
  homepage "https://github.com/throneproj/Throne"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Throne/Throne.app"

  zap trash: "~/Library/Preferences/Throne"
end
