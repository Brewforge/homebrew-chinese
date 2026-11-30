cask "blender-cn" do
  version "5.3.0"
  sha256 "2d802b54766741e612cead50b03ebbc8eb64dadc71eda932573d256b8a784720"

  url "https://mirrors.tuna.tsinghua.edu.cn/blender/release/Blender#{version.major_minor}/blender-#{version}-macos-arm64.dmg"
  name "Blender"
  desc "3D creation suite"
  homepage "https://www.blender.org/"

  livecheck do
    url "https://download.blender.org/release/"
    # 本 cask 只提供 Apple Silicon，没有 `arch` stanza，插值 `#{arch}` 在这里是
    # 空串（正则会退化成 `[._-]\.dmg`，永远不匹配，见 #1610），所以把 arm64
    # 写死。多架构的上游 blender.rb 才用 `#{arch}`。
    regex(/href=.*?blender[._-]v?(\d+(?:\.\d+)+)(?:[._-]macos)?[._-]arm64\.dmg/i)
    strategy :page_match do |page, regex|
      # Match major/minor versions from stable directory names
      major_minor_versions =
        page.scan(%r{href=["']?[^"' >]*?Blender[._-]?v?(\d+(?:\.\d+)+)/?["' >]}i)
            .flatten
            .uniq
            .sort_by { |v| Version.new(v) }
      next if major_minor_versions.blank?

      # Check the directory listing page for the highest major/minor version
      directory_page = Homebrew::Livecheck::Strategy.page_content(
        URI.join(@url, "Blender#{major_minor_versions.last}/").to_s,
      )[:content]
      next if directory_page.blank?

      directory_page.scan(regex).map { |match| match[0] }
    end
  end

  conflicts_with cask: %w[
    blender
    blender@lts
    blender@lts-cn
  ]
  depends_on arch: :arm64
  # 5.3.0 的 Blender.app 声明 LSMinimumSystemVersion 13.0，与上游 blender
  # 一致要求 Ventura（`brew audit --strict` 会校验这一项）。
  depends_on macos: :ventura

  app "Blender.app"
  command_wrapper "blender",
                  executable: "#{appdir}/Blender.app/Contents/MacOS/Blender"

  preflight_steps do
    set_permissions "*.app/**/__pycache__", "u+w", recursive: false
  end

  zap trash: [
    "~/Library/Application Support/Blender",
    "~/Library/Caches/Blender",
    "~/Library/Saved Application State/org.blenderfoundation.blender.savedState",
  ]
end
