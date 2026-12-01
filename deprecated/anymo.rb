# typed: strict
# frozen_string_literal: true

cask "anymo" do
  arch arm: "arm64", intel: "x64"

  version "2.9.8"
  sha256 :no_check

  url "https://anymoweb.com/app-mac-#{arch}.dmg"
  name "Anymo"
  desc "终身受用的抗遗忘卡片记忆笔记"
  homepage "https://anymoweb.com/"

  livecheck do
    url "https://anymoweb.com/app_client/latest.yml"
    regex(/version:\s*"?(\d+(?:\.\d+)+)"?/i)
  end

  depends_on :macos

  app "Anymo.app"

  preflight_steps do
    run "xattr", args: ["-cr", "{{staged_path}}/Anymo.app"]
  end

  zap trash: [
    "~/Library/Application Support/Anymo",
    "~/Library/Preferences/com.memo93.anymodesktop.plist",
  ]
end
