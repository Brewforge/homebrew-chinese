cask "ting-en" do
  version "26.11.3"
  sha256 "8b7705ca9d0613747db42d563a95993e52415c9ec915e0bf6f610430fd4d5651"

  url "https://static.frdic.com/pkg/ting_en/ting_en.dmg?v=#{version}",
      user_agent: :fake
  name "每日英语听力"
  desc "精听细读，更好学英语"
  homepage "https://www.francochinois.com/v4/en/app/ting"

  livecheck do
    url :homepage
    regex(/应用版本：(\d+(\.\d+)+)/i)
  end

  depends_on :macos

  app "每日英语听力.app"

  preflight_steps do
    run "xattr", args: ["-cr", "{{staged_path}}/每日英语听力.app"]
  end

  zap trash: [
    "~/Library/Application Support/ting_en",
    "~/Library/Caches/com.eusoft.ting.en",
    "~/Library/Preferences/com.eusoft.ting.en.plist",
    "~/Library/Saved Application State/com.eusoft.ting.en.savedState",
  ]
end
