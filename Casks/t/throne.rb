cask "throne" do
  arch arm: "arm64", intel: "amd64"

  version "1.5.1"
  sha256 arm:   "9c0d7ecf67ee9b5f9f6d389c7a27aa293629b2bcab9881b7d3a88cc24c832371",
         intel: "b39e8d63e504276eac6dabb21f61aa2e1dcac1a694d4f551978d50e46f65cfaf"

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
