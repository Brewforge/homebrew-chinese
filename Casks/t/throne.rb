cask "throne" do
  arch arm: "arm64", intel: "amd64"

  version "1.4.6"
  sha256 arm:   "6d2c36ca90951570cbea7075a68453ac43523555c10d3bac0ec4c2f2a4c98c55",
         intel: "27f7193152ea66e9a733711e59e0a53fbb5bb896c289a143df88548f00a9455a"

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
