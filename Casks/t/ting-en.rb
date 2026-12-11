cask "ting-en" do
  version "26.11.2"
  sha256 "5c5d3d20344fce707bba90283e86367c858d25412ba74c69a02c86be16563479"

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
