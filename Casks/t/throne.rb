cask "throne" do
  arch arm: "arm64", intel: "amd64"

  version "1.4.7"
  sha256 arm:   "9f00f6c10a93bc08e850afb56d537998a5ff054f653f65d9c77e426575436e18",
         intel: "e747532a88c7c7615cc9fcc0b6e2fa5a244cd2c440c58df31e7b3551e7438d32"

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
