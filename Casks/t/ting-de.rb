cask "ting-de" do
  version "26.11.3"
  sha256 "3f777604cc534790784fa94e22ca00b606dc4d727e6a4954c2393474e5acf289"

  url "https://static.frdic.com/pkg/ting_de/ting_de.dmg?v=#{version}",
      user_agent: :fake
  name "每日德语听力"
  desc "精听细读，更好学德语"
  homepage "https://www.francochinois.com/v4/de/app/ting"

  livecheck do
    url :homepage
    regex(/应用版本：(\d+(\.\d+)+)/i)
  end

  depends_on :macos

  app "每日德语听力.app"

  preflight_steps do
    run "xattr", args: ["-cr", "{{staged_path}}/每日德语听力.app"]
  end

  zap trash: [
    "~/Library/Application Support/ting_de",
    "~/Library/Caches/com.eusoft.ting.de",
    "~/Library/Preferdeces/com.eusoft.ting.de.plist",
    "~/Library/Saved Application State/com.eusoft.ting.de.savedState",
  ]
end
