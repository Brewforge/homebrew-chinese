cask "ting-fr" do
  version "26.11.3"
  sha256 "207bf75bfbd661262ba56390f1105dc5740a0067651cdf3a7e8a4dad4f8c73e4"

  url "https://static.frdic.com/pkg/ting_fr/ting_fr.dmg?v=#{version}",
      user_agent: :fake
  name "每日法语听力"
  desc "精听细读，更好学法语"
  homepage "https://www.francochinois.com/v4/fr/app/ting"

  livecheck do
    url :homepage
    regex(/应用版本：(\d+(\.\d+)+)/i)
  end

  depends_on :macos

  app "每日法语听力.app"

  preflight_steps do
    run "xattr", args: ["-cr", "{{staged_path}}/每日法语听力.app"]
  end

  zap trash: [
    "~/Library/Application Support/ting_fr",
    "~/Library/Caches/com.eusoft.ting.fr",
    "~/Library/Preferences/com.eusoft.ting.fr.plist",
    "~/Library/Saved Application State/com.eusoft.ting.fr.savedState",
  ]
end
